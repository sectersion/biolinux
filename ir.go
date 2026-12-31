package main

import (
	"fmt"
	"os"
	"strconv"
	"strings"
)

// ---------------------------------------------------------------------------
// LLVM IR types
// ---------------------------------------------------------------------------

type irType interface{}

type intType struct{ bits int }
type ptrType struct{}
type voidType struct{}
type arrayType struct {
	n    int
	elem irType
}
type structType struct {
	fields []irType
	packed bool
}
type namedType struct{ name string }
type opaqueType struct{}

func (t *intType) String() string   { return fmt.Sprintf("i%d", t.bits) }
func (t *ptrType) String() string   { return "ptr" }
func (t *voidType) String() string  { return "void" }
func (t *arrayType) String() string { return fmt.Sprintf("[%d x %s]", t.n, t.elem) }
func (t *structType) String() string {
	var parts []string
	for _, f := range t.fields {
		parts = append(parts, fmt.Sprint(f))
	}
	return "{ " + strings.Join(parts, ", ") + " }"
}
func (t *namedType) String() string  { return "%" + t.name }
func (t *opaqueType) String() string { return "opaque" }

func resolveType(t irType, mod *irModule) irType {
	for i := 0; i < 32; i++ {
		nt, ok := t.(*namedType)
		if !ok {
			return t
		}
		if mod == nil {
			return t
		}
		def, ok := mod.types[nt.name]
		if !ok {
			return t
		}
		t = def
	}
	return t
}

func alignUp(v, align int64) int64 {
	if align <= 1 {
		return v
	}
	return (v + align - 1) / align * align
}

func typeSize(t irType, mod *irModule) int64 {
	t = resolveType(t, mod)
	switch x := t.(type) {
	case *intType:
		if x.bits <= 8 {
			return 1
		}
		if x.bits <= 16 {
			return 2
		}
		if x.bits <= 32 {
			return 4
		}
		if x.bits <= 64 {
			return 8
		}
		return int64((x.bits + 7) / 8)
	case *ptrType:
		return 8
	case *voidType:
		return 0
	case *arrayType:
		return int64(x.n) * typeSize(x.elem, mod)
	case *structType:
		var off int64
		var maxAlign int64 = 1
		for _, f := range x.fields {
			a := typeAlign(f, mod)
			if a > maxAlign {
				maxAlign = a
			}
			if !x.packed {
				off = alignUp(off, a)
			}
			off += typeSize(f, mod)
		}
		if x.packed {
			return off
		}
		return alignUp(off, maxAlign)
	case *opaqueType:
		return 0
	}
	return 8
}

func typeAlign(t irType, mod *irModule) int64 {
	t = resolveType(t, mod)
	switch x := t.(type) {
	case *intType:
		s := typeSize(x, mod)
		if s < 1 {
			s = 1
		}
		if s > 16 {
			return 16
		}
		return s
	case *ptrType:
		return 8
	case *arrayType:
		return typeAlign(x.elem, mod)
	case *structType:
		if x.packed {
			return 1
		}
		var a int64 = 1
		for _, f := range x.fields {
			if fa := typeAlign(f, mod); fa > a {
				a = fa
			}
		}
		return a
	case *voidType:
		return 1
	case *opaqueType:
		return 1
	}
	return 8
}

func structFieldInfo(st *structType, idx int, mod *irModule) (offset int64, ft irType, err error) {
	if idx < 0 || idx >= len(st.fields) {
		return 0, nil, fmt.Errorf("struct index %d out of range (%d fields)", idx, len(st.fields))
	}
	var off int64
	for i := 0; i <= idx; i++ {
		f := st.fields[i]
		if !st.packed {
			off = alignUp(off, typeAlign(f, mod))
		}
		if i == idx {
			return off, f, nil
		}
		off += typeSize(f, mod)
	}
	return 0, nil, fmt.Errorf("unreachable")
}

func isIntegerType(t irType, mod *irModule) (*intType, bool) {
	t = resolveType(t, mod)
	it, ok := t.(*intType)
	return it, ok
}

// ---------------------------------------------------------------------------
// LLVM IR values / instructions
// ---------------------------------------------------------------------------

type opKind int

const (
	opReg opKind = iota
	opInt
	opGlobal
	opNull
	opUndef
)

type operand struct {
	typ    irType
	kind   opKind
	reg    string
	imm    int64
	global string
	offset int64
}

type phiIncoming struct {
	val   operand
	label string
}

type switchCase struct {
	val   int64
	label string
}

type inst struct {
	op     string
	result string
	typ    irType
	mod    *irModule

	// generic operands (loads/stores/arithmetic/icmp/select/casts)
	operands []operand
	pred     string
	dstType  irType

	// calls
	callee     operand
	hasCallee  bool
	calleeName string // direct @name
	args       []operand
	isAsm      bool
	asmText    string

	// phi
	phiIn []phiIncoming

	// getelementptr
	sourceType irType
	indices    []operand

	// branches / switch
	targets       []string
	switchDefault string
	switchCases   []switchCase

	// alloca count (optional)
	allocaCount *operand
}

type irBlock struct {
	label string
	insts []*inst
}

type irParam struct {
	name string
	typ  irType
}

type irFunction struct {
	name   string
	ret    irType
	params []irParam
	blocks []*irBlock
	mod    *irModule
}

// ---------------------------------------------------------------------------
// Constant values
// ---------------------------------------------------------------------------

type constVal interface{}

type constInt struct{ v int64 }
type constNull struct{}
type constUndef struct{}
type constZero struct{}
type constString struct{ data []byte }
type constAggregate struct{ elems []constVal }
type constGlobal struct {
	name   string
	offset int64
}
type constInttoptr struct{ v int64 }

type irGlobal struct {
	name     string
	typ      irType
	val      constVal
	align    int64
	external bool
	local    bool
	section  string
	mod      *irModule
}

type irModule struct {
	path      string
	types     map[string]irType
	globals   map[string]*irGlobal
	globalOrd []string
	funcs     map[string]*irFunction
	funcOrd   []string
}

// ---------------------------------------------------------------------------
// Text helpers
// ---------------------------------------------------------------------------

func stripComment(line string) string {
	inStr := false
	for i := 0; i < len(line); i++ {
		c := line[i]
		if c == '"' && (i == 0 || line[i-1] != '\\') {
			inStr = !inStr
		}
		if c == ';' && !inStr {
			return line[:i]
		}
	}
	return line
}

func bracketBalance(s string) int {
	bal := 0
	inStr := false
	for i := 0; i < len(s); i++ {
		c := s[i]
		if c == '"' && (i == 0 || s[i-1] != '\\') {
			inStr = !inStr
			continue
		}
		if inStr {
			continue
		}
		switch c {
		case '(', '[', '{', '<':
			bal++
		case ')', ']', '}', '>':
			bal--
		}
	}
	return bal
}

func splitTopLevel(s string, sep byte) []string {
	var out []string
	depth := 0
	inStr := false
	start := 0
	for i := 0; i < len(s); i++ {
		c := s[i]
		if c == '"' && (i == 0 || s[i-1] != '\\') {
			inStr = !inStr
			continue
		}
		if inStr {
			continue
		}
		switch c {
		case '(', '[', '{', '<':
			depth++
		case ')', ']', '}', '>':
			depth--
		case sep:
			if depth == 0 {
				out = append(out, strings.TrimSpace(s[start:i]))
				start = i + 1
			}
		}
	}
	out = append(out, strings.TrimSpace(s[start:]))
	return out
}

func unescapeIRString(s string) []byte {
	var out []byte
	for i := 0; i < len(s); i++ {
		c := s[i]
		if c != '\\' {
			out = append(out, c)
			continue
		}
		if i+2 < len(s) {
			if b, err := strconv.ParseUint(s[i+1:i+3], 16, 8); err == nil {
				out = append(out, byte(b))
				i += 2
				continue
			}
		}
		if i+1 < len(s) {
			switch s[i+1] {
			case 'n':
				out = append(out, '\n')
			case 't':
				out = append(out, '\t')
			case 'r':
				out = append(out, '\r')
			case '\\':
				out = append(out, '\\')
			case '"':
				out = append(out, '"')
			default:
				out = append(out, s[i+1])
			}
			i++
		}
	}
	return out
}

// ---------------------------------------------------------------------------
// Type parser
// ---------------------------------------------------------------------------

type typeParser struct {
	s   string
	pos int
	mod *irModule
}

func (p *typeParser) skipSpace() {
	for p.pos < len(p.s) && (p.s[p.pos] == ' ' || p.s[p.pos] == '\t') {
		p.pos++
	}
}

func (p *typeParser) parseType() (irType, error) {
	p.skipSpace()
	if p.pos >= len(p.s) {
		return nil, fmt.Errorf("unexpected end of type")
	}
	c := p.s[p.pos]
	switch {
	case c == 'i' && p.pos+1 < len(p.s) && p.s[p.pos+1] >= '0' && p.s[p.pos+1] <= '9':
		start := p.pos + 1
		p.pos = start
		for p.pos < len(p.s) && p.s[p.pos] >= '0' && p.s[p.pos] <= '9' {
			p.pos++
		}
		bits, _ := strconv.Atoi(p.s[start:p.pos])
		return &intType{bits: bits}, nil
	case strings.HasPrefix(p.s[p.pos:], "ptr"):
		p.pos += 3
		p.skipSpace()
		if strings.HasPrefix(p.s[p.pos:], "addrspace(") {
			depth := 0
			for p.pos < len(p.s) {
				if p.s[p.pos] == '(' {
					depth++
				} else if p.s[p.pos] == ')' {
					depth--
					if depth == 0 {
						p.pos++
						break
					}
				}
				p.pos++
			}
		}
		return &ptrType{}, nil
	case strings.HasPrefix(p.s[p.pos:], "void"):
		p.pos += 4
		return &voidType{}, nil
	case strings.HasPrefix(p.s[p.pos:], "opaque"):
		p.pos += 6
		return &opaqueType{}, nil
	case strings.HasPrefix(p.s[p.pos:], "float"), strings.HasPrefix(p.s[p.pos:], "double"), strings.HasPrefix(p.s[p.pos:], "half"), strings.HasPrefix(p.s[p.pos:], "x86_fp80"), strings.HasPrefix(p.s[p.pos:], "fp128"):
		return nil, fmt.Errorf("floating point type not supported: %s", p.s[p.pos:])
	case c == '[':
		p.pos++
		p.skipSpace()
		start := p.pos
		for p.pos < len(p.s) && p.s[p.pos] >= '0' && p.s[p.pos] <= '9' {
			p.pos++
		}
		n, err := strconv.Atoi(p.s[start:p.pos])
		if err != nil {
			return nil, fmt.Errorf("bad array size")
		}
		p.skipSpace()
		if !strings.HasPrefix(p.s[p.pos:], "x") {
			return nil, fmt.Errorf("expected 'x' in array type")
		}
		p.pos++
		elem, err := p.parseType()
		if err != nil {
			return nil, err
		}
		p.skipSpace()
		if p.pos >= len(p.s) || p.s[p.pos] != ']' {
			return nil, fmt.Errorf("expected ']' in array type")
		}
		p.pos++
		return &arrayType{n: n, elem: elem}, nil
	case c == '{':
		return p.parseStructBody(false)
	case c == '<' && p.pos+1 < len(p.s) && p.s[p.pos+1] == '{':
		p.pos++
		return p.parseStructBody(true)
	case c == '%':
		p.pos++
		start := p.pos
		for p.pos < len(p.s) && !strings.ContainsRune(" ,()[]{}<>", rune(p.s[p.pos])) {
			p.pos++
		}
		name := p.s[start:p.pos]
		if p.mod != nil {
			if def, ok := p.mod.types[name]; ok {
				return def, nil
			}
		}
		return &namedType{name: name}, nil
	}
	return nil, fmt.Errorf("cannot parse type at %q", p.s[p.pos:])
}

func (p *typeParser) parseStructBody(packed bool) (irType, error) {
	if p.pos >= len(p.s) || p.s[p.pos] != '{' {
		return nil, fmt.Errorf("expected '{'")
	}
	p.pos++
	st := &structType{packed: packed}
	p.skipSpace()
	if p.pos < len(p.s) && p.s[p.pos] == '}' {
		p.pos++
		return st, nil
	}
	for {
		ft, err := p.parseType()
		if err != nil {
			return nil, err
		}
		st.fields = append(st.fields, ft)
		p.skipSpace()
		if p.pos >= len(p.s) {
			return nil, fmt.Errorf("unterminated struct type")
		}
		if p.s[p.pos] == ',' {
			p.pos++
			continue
		}
		if p.s[p.pos] == '}' {
			p.pos++
			if packed {
				if p.pos >= len(p.s) || p.s[p.pos] != '>' {
					return nil, fmt.Errorf("expected '>' after packed struct")
				}
				p.pos++
			}
			return st, nil
		}
		return nil, fmt.Errorf("unexpected character %q in struct type", p.s[p.pos])
	}
}

func parseTypeText(s string, mod *irModule) (irType, string, error) {
	p := &typeParser{s: strings.TrimSpace(s), mod: mod}
	t, err := p.parseType()
	if err != nil {
		return nil, "", err
	}
	return t, strings.TrimSpace(p.s[p.pos:]), nil
}

// parseTypedOperand parses "<type> [attrs] <value>".
func parseTypedOperand(text string, mod *irModule) (operand, error) {
	text = strings.TrimSpace(text)
	t, rest, err := parseTypeText(text, mod)
	if err != nil {
		return operand{}, err
	}
	op, err := parseValue(rest, t, mod)
	if err != nil {
		return operand{}, err
	}
	op.typ = t
	return op, nil
}

var attrTokens = map[string]bool{
	"noundef": true, "zeroext": true, "signext": true, "nonnull": true,
	"noalias": true, "nocapture": true, "readonly": true, "readnone": true,
	"writeonly": true, "inreg": true, "byval": true, "byref": true,
	"sret": true, "immarg": true, "returned": true, "swiftself": true,
	"swifterror": true, "volatile": true, "atomic": true, "tail": true,
	"musttail": true, "notail": true, "nofree": true, "nosync": true,
	"willreturn": true, "noreturn": true, "speculatable": true, "nounwind": true,
	"naked": true, "optnone": true, "alwaysinline": true, "noinline": true,
	"alignstack": true, "cold": true, "hot": true, "convergent": true,
	"dso_local": true, "dso_preemptable": true, "internal": true, "private": true,
	"external": true, "linkonce_odr": true, "weak_odr": true, "common": true,
	"hidden": true, "protected": true, "default": true, "unnamed_addr": true,
	"local_unnamed_addr": true, "appending": true, "extern_weak": true,
	"thread_local": true,
}

func skipAttrPrefix(s string) string {
	s = strings.TrimSpace(s)
	for {
		if s == "" {
			return s
		}
		// strip parenthesised attribute arguments like align(8), dereferenceable(16), range(...)
		lower := s
		if strings.HasPrefix(lower, "align ") {
			fields := strings.Fields(lower)
			if len(fields) >= 2 {
				s = strings.TrimSpace(lower[len("align ")+len(fields[1]):])
				continue
			}
		}
		if strings.HasPrefix(lower, "align(") {
			if idx := strings.IndexByte(lower, ')'); idx >= 0 {
				s = strings.TrimSpace(lower[idx+1:])
				continue
			}
		}
		for _, prefix := range []string{"dereferenceable(", "dereferenceable_or_null(", "range(", "elementtype(", "byval(", "byref(", "alignstack(", "memory("} {
			if strings.HasPrefix(lower, prefix) {
				if idx := strings.IndexByte(lower, ')'); idx >= 0 {
					s = strings.TrimSpace(lower[idx+1:])
					goto next
				}
			}
		}
		{
			fields := strings.Fields(s)
			if len(fields) == 0 {
				return s
			}
			word := strings.TrimSuffix(fields[0], ",")
			if attrTokens[word] || strings.HasPrefix(word, "#") || strings.HasPrefix(word, "!") {
				s = strings.TrimSpace(s[len(fields[0]):])
				continue
			}
		}
	next:
		return s
	}
}

func parseValue(text string, typ irType, mod *irModule) (operand, error) {
	text = skipAttrPrefix(text)
	if text == "" {
		return operand{}, fmt.Errorf("empty value")
	}
	op := operand{typ: typ}
	switch {
	case text[0] == '%':
		name := strings.Fields(text[1:])[0]
		op.kind = opReg
		op.reg = name
		return op, nil
	case text[0] == '@':
		name := strings.Fields(text[1:])[0]
		name = strings.TrimRight(name, ",")
		op.kind = opGlobal
		op.global = name
		return op, nil
	case strings.HasPrefix(text, "true"):
		op.kind = opInt
		op.imm = 1
		return op, nil
	case strings.HasPrefix(text, "false"):
		op.kind = opInt
		op.imm = 0
		return op, nil
	case strings.HasPrefix(text, "null"):
		op.kind = opNull
		return op, nil
	case strings.HasPrefix(text, "undef"), strings.HasPrefix(text, "poison"), strings.HasPrefix(text, "zeroinitializer"):
		op.kind = opUndef
		return op, nil
	case strings.HasPrefix(text, "inttoptr"):
		inner := strings.TrimSpace(text[len("inttoptr"):])
		inner = strings.TrimPrefix(inner, "(")
		inner = strings.TrimSuffix(strings.TrimSpace(inner), ")")
		parts := strings.SplitN(inner, " to ", 2)
		io, err := parseTypedOperand(parts[0], mod)
		if err != nil {
			return operand{}, err
		}
		op.kind = opInt
		op.imm = io.imm
		return op, nil
	case strings.HasPrefix(text, "getelementptr"):
		return parseConstGEP(text, typ, mod)
	case strings.HasPrefix(text, "bitcast"), strings.HasPrefix(text, "ptrtoint"):
		inner := strings.TrimSpace(text[strings.IndexByte(text, '(')+1:])
		if idx := strings.LastIndex(inner, " to "); idx >= 0 {
			inner = inner[:idx]
		}
		inner = strings.TrimSuffix(strings.TrimSpace(inner), ")")
		return parseTypedOperand(inner, mod)
	case strings.HasPrefix(text, "c\""):
		// string constant used as an operand: materialise as an anonymous global later
		return operand{}, fmt.Errorf("inline string constant not supported as operand")
	case text[0] == '-' || (text[0] >= '0' && text[0] <= '9'):
		fields := strings.Fields(text)
		tok := fields[0]
		tok = strings.TrimRight(tok, ",")
		v, err := strconv.ParseInt(tok, 0, 64)
		if err != nil {
			// unsigned value beyond int64 range
			uv, uerr := strconv.ParseUint(tok, 0, 64)
			if uerr != nil {
				return operand{}, fmt.Errorf("bad integer %q", tok)
			}
			v = int64(uv)
		}
		op.kind = opInt
		op.imm = v
		return op, nil
	}
	return operand{}, fmt.Errorf("cannot parse value %q", text)
}

func parseConstGEP(text string, typ irType, mod *irModule) (operand, error) {
	// getelementptr [inbounds] (sourceType, ptr @sym, indices...)
	start := strings.IndexByte(text, '(')
	if start < 0 {
		return operand{}, fmt.Errorf("bad constant getelementptr")
	}
	depth := 0
	end := -1
	for i := start; i < len(text); i++ {
		if text[i] == '(' {
			depth++
		} else if text[i] == ')' {
			depth--
			if depth == 0 {
				end = i
				break
			}
		}
	}
	if end < 0 {
		return operand{}, fmt.Errorf("unterminated constant getelementptr")
	}
	parts := splitTopLevel(text[start+1:end], ',')
	if len(parts) < 2 {
		return operand{}, fmt.Errorf("bad constant getelementptr args")
	}
	srcType, _, err := parseTypeText(parts[0], mod)
	if err != nil {
		return operand{}, err
	}
	base, err := parseTypedOperand(parts[1], mod)
	if err != nil {
		return operand{}, err
	}
	var indices []operand
	for _, part := range parts[2:] {
		idx, err := parseTypedOperand(part, mod)
		if err != nil {
			return operand{}, err
		}
		indices = append(indices, idx)
	}
	constOff, dyn, err := gepOffset(srcType, indices, mod)
	if err != nil {
		return operand{}, err
	}
	if len(dyn) != 0 {
		return operand{}, fmt.Errorf("non-constant index in constant getelementptr")
	}
	out := operand{typ: typ}
	switch base.kind {
	case opGlobal:
		out.kind = opGlobal
		out.global = base.global
		out.offset = base.offset + constOff
	case opInt:
		out.kind = opInt
		out.imm = base.imm + constOff
	default:
		return operand{}, fmt.Errorf("unsupported constant getelementptr base")
	}
	return out, nil
}

// ---------------------------------------------------------------------------
// GEP offsets
// ---------------------------------------------------------------------------

type gepTerm struct {
	op    operand
	scale int64
}

func gepOffset(srcType irType, indices []operand, mod *irModule) (int64, []gepTerm, error) {
	var constOff int64
	var dyn []gepTerm
	cur := srcType
	for i, idx := range indices {
		if i == 0 {
			scale := typeSize(cur, mod)
			if idx.kind == opInt {
				constOff += idx.imm * scale
			} else {
				dyn = append(dyn, gepTerm{op: idx, scale: scale})
			}
			continue
		}
		rt := resolveType(cur, mod)
		switch x := rt.(type) {
		case *arrayType:
			scale := typeSize(x.elem, mod)
			if idx.kind == opInt {
				constOff += idx.imm * scale
			} else {
				dyn = append(dyn, gepTerm{op: idx, scale: scale})
			}
			cur = x.elem
		case *structType:
			if idx.kind != opInt {
				return 0, nil, fmt.Errorf("dynamic struct field index in getelementptr")
			}
			off, ft, err := structFieldInfo(x, int(idx.imm), mod)
			if err != nil {
				return 0, nil, err
			}
			constOff += off
			cur = ft
		default:
			return 0, nil, fmt.Errorf("cannot index type %v in getelementptr", cur)
		}
	}
	return constOff, dyn, nil
}

// ---------------------------------------------------------------------------
// Constant parsing
// ---------------------------------------------------------------------------

func parseConstant(typ irType, text string, mod *irModule) (constVal, error) {
	text = strings.TrimSpace(text)
	rt := resolveType(typ, mod)
	if text == "" || text == "zeroinitializer" {
		return constZero{}, nil
	}
	if text == "null" {
		return constNull{}, nil
	}
	if text == "undef" || text == "poison" {
		return constUndef{}, nil
	}
	if text == "true" {
		return constInt{v: 1}, nil
	}
	if text == "false" {
		return constInt{v: 0}, nil
	}
	if strings.HasPrefix(text, "c\"") && strings.HasSuffix(text, "\"") {
		return constString{data: unescapeIRString(text[2 : len(text)-1])}, nil
	}
	if strings.HasPrefix(text, "inttoptr") {
		inner := strings.TrimSpace(text[len("inttoptr"):])
		inner = strings.TrimPrefix(inner, "(")
		inner = strings.TrimSuffix(strings.TrimSpace(inner), ")")
		parts := strings.SplitN(inner, " to ", 2)
		op, err := parseTypedOperand(parts[0], mod)
		if err != nil {
			return nil, err
		}
		return constInttoptr{v: op.imm}, nil
	}
	if strings.HasPrefix(text, "getelementptr") {
		op, err := parseConstGEP(text, typ, mod)
		if err != nil {
			return nil, err
		}
		if op.kind == opGlobal {
			return constGlobal{name: op.global, offset: op.offset}, nil
		}
		return constInttoptr{v: op.imm}, nil
	}
	if strings.HasPrefix(text, "bitcast") || strings.HasPrefix(text, "ptrtoint") {
		inner := strings.TrimSpace(text[strings.IndexByte(text, '(')+1:])
		if idx := strings.LastIndex(inner, " to "); idx >= 0 {
			inner = inner[:idx]
		}
		inner = strings.TrimSuffix(strings.TrimSpace(inner), ")")
		op, err := parseTypedOperand(inner, mod)
		if err != nil {
			return nil, err
		}
		if op.kind == opGlobal {
			return constGlobal{name: op.global, offset: op.offset}, nil
		}
		return constInttoptr{v: op.imm}, nil
	}
	if text[0] == '@' {
		name := strings.Fields(text[1:])[0]
		return constGlobal{name: name}, nil
	}
	switch x := rt.(type) {
	case *structType:
		inner := strings.TrimSpace(text)
		if strings.HasPrefix(inner, "<{") {
			inner = strings.TrimPrefix(inner, "<{")
			inner = strings.TrimSuffix(inner, "}>")
		} else if strings.HasPrefix(inner, "{") {
			inner = strings.TrimPrefix(inner, "{")
			inner = strings.TrimSuffix(inner, "}")
		} else {
			return nil, fmt.Errorf("bad struct constant %q", text)
		}
		parts := splitTopLevel(inner, ',')
		agg := constAggregate{}
		for i, part := range parts {
			if strings.TrimSpace(part) == "" {
				continue
			}
			if i >= len(x.fields) {
				break
			}
			ft := x.fields[i]
			_, rest, err := parseTypeText(part, mod)
			if err != nil {
				return nil, err
			}
			cv, err := parseConstant(ft, rest, mod)
			if err != nil {
				return nil, err
			}
			agg.elems = append(agg.elems, cv)
		}
		for len(agg.elems) < len(x.fields) {
			agg.elems = append(agg.elems, constZero{})
		}
		return agg, nil
	case *arrayType:
		inner := strings.TrimSpace(text)
		if !strings.HasPrefix(inner, "[") || !strings.HasSuffix(inner, "]") {
			return nil, fmt.Errorf("bad array constant %q", text)
		}
		inner = strings.TrimSpace(inner[1 : len(inner)-1])
		if inner == "" {
			return constAggregate{}, nil
		}
		parts := splitTopLevel(inner, ',')
		agg := constAggregate{}
		for _, part := range parts {
			if strings.TrimSpace(part) == "" {
				continue
			}
			_, rest, err := parseTypeText(part, mod)
			if err != nil {
				return nil, err
			}
			cv, err := parseConstant(x.elem, rest, mod)
			if err != nil {
				return nil, err
			}
			agg.elems = append(agg.elems, cv)
		}
		return agg, nil
	}
	if text[0] == '-' || (text[0] >= '0' && text[0] <= '9') {
		tok := strings.TrimRight(strings.Fields(text)[0], ",")
		v, err := strconv.ParseInt(tok, 0, 64)
		if err != nil {
			uv, uerr := strconv.ParseUint(tok, 0, 64)
			if uerr != nil {
				return nil, fmt.Errorf("bad integer constant %q", tok)
			}
			v = int64(uv)
		}
		return constInt{v: v}, nil
	}
	return nil, fmt.Errorf("cannot parse constant %q of type %v", text, typ)
}

// ---------------------------------------------------------------------------
// Module parsing
// ---------------------------------------------------------------------------

func parseIRFile(path string) (*irModule, error) {
	data, err := os.ReadFile(path)
	if err != nil {
		return nil, err
	}
	return parseIRModule(string(data), path)
}

func parseIRModule(src, path string) (*irModule, error) {
	mod := &irModule{
		path:    path,
		types:   map[string]irType{},
		globals: map[string]*irGlobal{},
		funcs:   map[string]*irFunction{},
	}
	rawLines := strings.Split(strings.ReplaceAll(src, "\r\n", "\n"), "\n")
	lines := make([]string, 0, len(rawLines))
	for _, l := range rawLines {
		lines = append(lines, l)
	}

	i := 0
	for i < len(lines) {
		line := strings.TrimSpace(stripComment(lines[i]))
		if line == "" {
			i++
			continue
		}
		switch {
		case strings.HasPrefix(line, "source_filename"), strings.HasPrefix(line, "target "), strings.HasPrefix(line, "!"), strings.HasPrefix(line, ";"):
			i++
		case strings.HasPrefix(line, "attributes "):
			bal := bracketBalance(line)
			i++
			for bal > 0 && i < len(lines) {
				bal += bracketBalance(stripComment(lines[i]))
				i++
			}
		case strings.HasPrefix(line, "module asm"):
			bal := bracketBalance(line)
			i++
			for bal > 0 && i < len(lines) {
				bal += bracketBalance(lines[i])
				i++
			}
			for i < len(lines) && strings.HasPrefix(strings.TrimSpace(lines[i]), "\"") {
				i++
			}
		case strings.HasPrefix(line, "declare "):
			i++
		case strings.HasPrefix(line, "define "):
			fn, next, err := parseFunctionDef(lines, i, mod)
			if err != nil {
				return nil, fmt.Errorf("%s: %v", path, err)
			}
			if _, dup := mod.funcs[fn.name]; dup {
				return nil, fmt.Errorf("%s: duplicate function %s", path, fn.name)
			}
			mod.funcs[fn.name] = fn
			mod.funcOrd = append(mod.funcOrd, fn.name)
			i = next
		case strings.HasPrefix(line, "%"):
			// named type definition: %name = type ...
			eq := strings.Index(line, "=")
			if eq < 0 {
				return nil, fmt.Errorf("%s: bad type definition: %s", path, line)
			}
			name := strings.TrimSpace(line[1:eq])
			rest := strings.TrimSpace(line[eq+1:])
			if !strings.HasPrefix(rest, "type") {
				return nil, fmt.Errorf("%s: unsupported top-level definition: %s", path, line)
			}
			rest = strings.TrimSpace(rest[len("type"):])
			t, _, err := parseTypeText(rest, mod)
			if err != nil {
				return nil, fmt.Errorf("%s: type %s: %v", path, name, err)
			}
			mod.types[name] = t
			i++
		case strings.HasPrefix(line, "@"):
			// globals can wrap; accumulate until balanced
			acc := line
			bal := bracketBalance(line)
			for bal > 0 && i+1 < len(lines) {
				i++
				next := strings.TrimSpace(stripComment(lines[i]))
				acc += " " + next
				bal += bracketBalance(next)
			}
			g, err := parseGlobal(acc, mod)
			if err != nil {
				return nil, fmt.Errorf("%s: %v", path, err)
			}
			if _, dup := mod.globals[g.name]; dup {
				return nil, fmt.Errorf("%s: duplicate global %s", path, g.name)
			}
			mod.globals[g.name] = g
			mod.globalOrd = append(mod.globalOrd, g.name)
			i++
		default:
			return nil, fmt.Errorf("%s:%d: unexpected top-level line: %s", path, i+1, line)
		}
	}
	return mod, nil
}

func parseGlobal(line string, mod *irModule) (*irGlobal, error) {
	eq := strings.Index(line, "=")
	if eq < 0 {
		return nil, fmt.Errorf("bad global: %s", line)
	}
	name := strings.TrimSpace(strings.TrimPrefix(strings.TrimSpace(line[:eq]), "@"))
	rest := strings.TrimSpace(line[eq+1:])
	fields := strings.Fields(rest)
	external := false
	local := false
	kindIdx := -1
	for i, f := range fields {
		if f == "external" {
			external = true
		}
		if f == "private" || f == "internal" {
			local = true
		}
		if f == "global" || f == "constant" {
			kindIdx = i
			break
		}
	}
	if kindIdx < 0 {
		return nil, fmt.Errorf("global %s has no global/constant keyword", name)
	}
	// locate the byte offset of the keyword in rest
	pos := 0
	for i := 0; i <= kindIdx; i++ {
		idx := strings.Index(rest[pos:], fields[i])
		pos += idx + len(fields[i])
	}
	after := strings.TrimSpace(rest[pos:])
	typ, tail, err := parseTypeText(after, mod)
	if err != nil {
		return nil, fmt.Errorf("global %s: %v", name, err)
	}
	g := &irGlobal{name: name, typ: typ, external: external, local: local, mod: mod}
	if external {
		return g, nil
	}
	parts := splitTopLevel(tail, ',')
	initText := ""
	if len(parts) > 0 {
		initText = parts[0]
	}
	for _, part := range parts[1:] {
		part = strings.TrimSpace(part)
		if strings.HasPrefix(part, "align ") {
			v, _ := strconv.ParseInt(strings.TrimSpace(strings.TrimPrefix(part, "align ")), 10, 64)
			g.align = v
		} else if strings.HasPrefix(part, "section ") {
			g.section = strings.Trim(strings.TrimSpace(strings.TrimPrefix(part, "section ")), "\"")
		}
	}
	val, err := parseConstant(typ, initText, mod)
	if err != nil {
		return nil, fmt.Errorf("global %s initializer: %v", name, err)
	}
	g.val = val
	if g.align == 0 {
		g.align = typeAlign(typ, mod)
	}
	return g, nil
}

func parseFunctionDef(lines []string, start int, mod *irModule) (*irFunction, int, error) {
	header := strings.TrimSpace(lines[start])
	i := start
	for !strings.HasSuffix(strings.TrimSpace(header), "{") && i+1 < len(lines) {
		i++
		next := strings.TrimSpace(stripComment(lines[i]))
		header += " " + next
	}
	if !strings.HasSuffix(strings.TrimSpace(header), "{") {
		return nil, start, fmt.Errorf("unterminated function header")
	}
	header = strings.TrimSuffix(strings.TrimSpace(header), "{")
	header = strings.TrimSpace(strings.TrimPrefix(header, "define"))
	// find @name(
	at := strings.Index(header, "@")
	if at < 0 {
		return nil, start, fmt.Errorf("bad function header: %s", header)
	}
	before := strings.TrimSpace(header[:at])
	nameStart := at + 1
	nameEnd := nameStart
	for nameEnd < len(header) && header[nameEnd] != '(' && header[nameEnd] != ' ' {
		nameEnd++
	}
	name := header[nameStart:nameEnd]
	// return type: scan tokens right-to-left in before for a parseable type
	toks := strings.Fields(before)
	ret, err := parseReturnType(toks, mod)
	if err != nil {
		return nil, start, fmt.Errorf("function %s return type: %v", name, err)
	}
	// params between matching parens
	open := strings.IndexByte(header[nameEnd:], '(')
	if open < 0 {
		return nil, start, fmt.Errorf("function %s missing parameter list", name)
	}
	open += nameEnd
	depth := 0
	closeIdx := -1
	for j := open; j < len(header); j++ {
		if header[j] == '(' {
			depth++
		} else if header[j] == ')' {
			depth--
			if depth == 0 {
				closeIdx = j
				break
			}
		}
	}
	if closeIdx < 0 {
		return nil, start, fmt.Errorf("function %s unterminated params", name)
	}
	paramsText := header[open+1 : closeIdx]
	fn := &irFunction{name: name, ret: ret, mod: mod}
	if strings.TrimSpace(paramsText) != "" {
		parts := splitTopLevel(paramsText, ',')
		for idx, part := range parts {
			part = strings.TrimSpace(part)
			if part == "..." {
				continue
			}
			pt, rest, err := parseTypeText(part, mod)
			if err != nil {
				return nil, start, fmt.Errorf("function %s param %d: %v", name, idx, err)
			}
			_ = rest
			// parameter name is the last %token, if any
			pname := fmt.Sprintf("arg%d", idx)
			fields := strings.Fields(part)
			for j := len(fields) - 1; j >= 0; j-- {
				if strings.HasPrefix(fields[j], "%") {
					pname = strings.TrimPrefix(fields[j], "%")
					break
				}
			}
			fn.params = append(fn.params, irParam{name: pname, typ: pt})
		}
	}

	// parse body
	i++
	var curBlock *irBlock
	ensureBlock := func(label string) *irBlock {
		b := &irBlock{label: label}
		fn.blocks = append(fn.blocks, b)
		return b
	}
	curBlock = nil
	for i < len(lines) {
		raw := stripComment(lines[i])
		trimmed := strings.TrimSpace(raw)
		if trimmed == "" {
			i++
			continue
		}
		if trimmed == "}" {
			i++
			break
		}
		if !strings.HasPrefix(raw, " ") && !strings.HasPrefix(raw, "\t") && strings.HasSuffix(trimmed, ":") {
			label := strings.TrimSuffix(trimmed, ":")
			curBlock = ensureBlock(label)
			i++
			continue
		}
		// accumulate multi-line instructions (switch)
		acc := trimmed
		for bracketBalance(acc) > 0 && i+1 < len(lines) {
			i++
			acc += " " + strings.TrimSpace(stripComment(lines[i]))
		}
		if curBlock == nil {
			curBlock = ensureBlock("entry")
		}
		in, err := parseInstruction(acc, mod, fn)
		if err != nil {
			return nil, start, fmt.Errorf("function %s: %v (line: %s)", name, err, acc)
		}
		curBlock.insts = append(curBlock.insts, in)
		i++
	}
	if len(fn.blocks) == 0 {
		return nil, start, fmt.Errorf("function %s has empty body", name)
	}
	return fn, i, nil
}

func parseReturnType(toks []string, mod *irModule) (irType, error) {
	// scan right to left for the first token that parses as a complete type
	for i := len(toks) - 1; i >= 0; i-- {
		tok := toks[i]
		if attrTokens[tok] || strings.HasPrefix(tok, "#") {
			continue
		}
		if t, rest, err := parseTypeText(tok, mod); err == nil && rest == "" {
			return t, nil
		}
	}
	return nil, fmt.Errorf("cannot determine return type from %v", toks)
}

// ---------------------------------------------------------------------------
// Instruction parsing
// ---------------------------------------------------------------------------

func stripTrailingMetadata(s string) string {
	parts := splitTopLevel(s, ',')
	for len(parts) > 0 && strings.HasPrefix(strings.TrimSpace(parts[len(parts)-1]), "!") {
		parts = parts[:len(parts)-1]
	}
	return strings.Join(parts, ", ")
}

func parseInstruction(line string, mod *irModule, fn *irFunction) (*inst, error) {
	in := &inst{mod: mod}
	rest := strings.TrimSpace(line)
	if strings.HasPrefix(rest, "%") {
		eq := strings.Index(rest, "=")
		if eq < 0 {
			return nil, fmt.Errorf("bad assignment")
		}
		in.result = strings.TrimSpace(strings.TrimPrefix(rest[:eq], "%"))
		rest = strings.TrimSpace(rest[eq+1:])
	}
	// opcode is first word
	sp := strings.IndexAny(rest, " \t")
	op := rest
	if sp >= 0 {
		op = rest[:sp]
		rest = strings.TrimSpace(rest[sp+1:])
	} else {
		rest = ""
	}
	in.op = op
	rest = stripTrailingMetadata(rest)

	switch op {
	case "alloca":
		t, tail, err := parseTypeText(rest, mod)
		if err != nil {
			return nil, err
		}
		in.typ = t
		if tail != "" {
			parts := splitTopLevel(tail, ',')
			for _, p := range parts {
				p = strings.TrimSpace(p)
				if p == "" || strings.HasPrefix(p, "align") || strings.HasPrefix(p, "addrspace") {
					continue
				}
				cnt, err := parseTypedOperand(p, mod)
				if err != nil {
					return nil, err
				}
				in.allocaCount = &cnt
			}
		}
	case "load":
		rest = strings.TrimSpace(strings.TrimPrefix(rest, "volatile"))
		parts := splitTopLevel(rest, ',')
		if len(parts) < 2 {
			return nil, fmt.Errorf("bad load")
		}
		t, _, err := parseTypeText(parts[0], mod)
		if err != nil {
			return nil, err
		}
		in.typ = t
		ptr, err := parseTypedOperand(parts[1], mod)
		if err != nil {
			return nil, err
		}
		in.operands = []operand{ptr}
	case "store":
		rest = strings.TrimSpace(strings.TrimPrefix(rest, "volatile"))
		parts := splitTopLevel(rest, ',')
		if len(parts) < 2 {
			return nil, fmt.Errorf("bad store")
		}
		val, err := parseTypedOperand(parts[0], mod)
		if err != nil {
			return nil, err
		}
		ptr, err := parseTypedOperand(parts[1], mod)
		if err != nil {
			return nil, err
		}
		in.typ = val.typ
		in.operands = []operand{val, ptr}
	case "getelementptr":
		for {
			fields := strings.Fields(rest)
			if len(fields) == 0 {
				return nil, fmt.Errorf("bad getelementptr")
			}
			f := fields[0]
			if f == "inbounds" || f == "nuw" || f == "nusw" || f == "inrange" {
				rest = strings.TrimSpace(strings.TrimPrefix(rest, f))
				continue
			}
			break
		}
		parts := splitTopLevel(rest, ',')
		if len(parts) < 2 {
			return nil, fmt.Errorf("bad getelementptr operands")
		}
		st, _, err := parseTypeText(parts[0], mod)
		if err != nil {
			return nil, err
		}
		base, err := parseTypedOperand(parts[1], mod)
		if err != nil {
			return nil, err
		}
		in.sourceType = st
		in.operands = []operand{base}
		for _, p := range parts[2:] {
			idx, err := parseTypedOperand(p, mod)
			if err != nil {
				return nil, err
			}
			in.indices = append(in.indices, idx)
		}
	case "icmp":
		parts := splitTopLevel(rest, ',')
		if len(parts) != 2 {
			return nil, fmt.Errorf("bad icmp")
		}
		fields := strings.Fields(parts[0])
		if len(fields) < 2 {
			return nil, fmt.Errorf("bad icmp lhs")
		}
		in.pred = fields[0]
		lhs, err := parseTypedOperand(strings.TrimSpace(strings.TrimPrefix(parts[0], in.pred)), mod)
		if err != nil {
			return nil, err
		}
		rhs, err := parseValue(parts[1], lhs.typ, mod)
		if err != nil {
			return nil, err
		}
		rhs.typ = lhs.typ
		in.typ = lhs.typ
		in.operands = []operand{lhs, rhs}
	case "add", "sub", "mul", "udiv", "sdiv", "urem", "srem", "shl", "lshr", "ashr", "and", "or", "xor":
		for {
			fields := strings.Fields(rest)
			if len(fields) == 0 {
				return nil, fmt.Errorf("bad binary op")
			}
			f := fields[0]
			if f == "nuw" || f == "nsw" || f == "exact" || f == "disjoint" {
				rest = strings.TrimSpace(strings.TrimPrefix(rest, f))
				continue
			}
			break
		}
		parts := splitTopLevel(rest, ',')
		if len(parts) != 2 {
			return nil, fmt.Errorf("bad binary operands")
		}
		lhs, err := parseTypedOperand(parts[0], mod)
		if err != nil {
			return nil, err
		}
		rhs, err := parseValue(parts[1], lhs.typ, mod)
		if err != nil {
			return nil, err
		}
		rhs.typ = lhs.typ
		in.typ = lhs.typ
		in.operands = []operand{lhs, rhs}
	case "zext", "sext", "trunc", "ptrtoint", "inttoptr", "bitcast":
		idx := strings.LastIndex(rest, " to ")
		if idx < 0 {
			return nil, fmt.Errorf("bad cast")
		}
		src, err := parseTypedOperand(rest[:idx], mod)
		if err != nil {
			return nil, err
		}
		dst, _, err := parseTypeText(strings.TrimSpace(rest[idx+4:]), mod)
		if err != nil {
			return nil, err
		}
		in.operands = []operand{src}
		in.typ = src.typ
		in.dstType = dst
	case "select":
		parts := splitTopLevel(rest, ',')
		if len(parts) != 3 {
			return nil, fmt.Errorf("bad select")
		}
		cond, err := parseTypedOperand(parts[0], mod)
		if err != nil {
			return nil, err
		}
		tval, err := parseTypedOperand(parts[1], mod)
		if err != nil {
			return nil, err
		}
		fval, err := parseTypedOperand(parts[2], mod)
		if err != nil {
			return nil, err
		}
		in.typ = tval.typ
		in.operands = []operand{cond, tval, fval}
	case "phi":
		t, tail, err := parseTypeText(rest, mod)
		if err != nil {
			return nil, err
		}
		in.typ = t
		tail = strings.TrimSpace(tail)
		for tail != "" {
			if tail[0] != '[' {
				return nil, fmt.Errorf("bad phi incoming: %s", tail)
			}
			depth := 0
			end := -1
			for j := 0; j < len(tail); j++ {
				if tail[j] == '[' {
					depth++
				} else if tail[j] == ']' {
					depth--
					if depth == 0 {
						end = j
						break
					}
				}
			}
			if end < 0 {
				return nil, fmt.Errorf("unterminated phi incoming")
			}
			inner := tail[1:end]
			parts := splitTopLevel(inner, ',')
			if len(parts) != 2 {
				return nil, fmt.Errorf("bad phi pair")
			}
			val, err := parseValue(parts[0], t, mod)
			if err != nil {
				return nil, err
			}
			label := strings.TrimPrefix(strings.TrimSpace(parts[1]), "%")
			in.phiIn = append(in.phiIn, phiIncoming{val: val, label: label})
			tail = strings.TrimSpace(tail[end+1:])
			tail = strings.TrimPrefix(tail, ",")
			tail = strings.TrimSpace(tail)
		}
	case "call":
		if err := parseCall(in, rest, mod); err != nil {
			return nil, err
		}
	case "br":
		if strings.HasPrefix(rest, "label ") {
			in.targets = []string{strings.TrimPrefix(strings.TrimSpace(strings.TrimPrefix(rest, "label ")), "%")}
		} else {
			parts := splitTopLevel(rest, ',')
			if len(parts) != 3 {
				return nil, fmt.Errorf("bad conditional br")
			}
			cond, err := parseTypedOperand(parts[0], mod)
			if err != nil {
				return nil, err
			}
			in.operands = []operand{cond}
			in.targets = []string{
				strings.TrimPrefix(strings.TrimSpace(strings.TrimPrefix(strings.TrimSpace(parts[1]), "label ")), "%"),
				strings.TrimPrefix(strings.TrimSpace(strings.TrimPrefix(strings.TrimSpace(parts[2]), "label ")), "%"),
			}
		}
	case "ret":
		if strings.TrimSpace(rest) == "void" {
			in.operands = nil
		} else {
			val, err := parseTypedOperand(rest, mod)
			if err != nil {
				return nil, err
			}
			in.operands = []operand{val}
		}
	case "unreachable":
		// nothing
	case "switch":
		if err := parseSwitch(in, rest, mod); err != nil {
			return nil, err
		}
	default:
		return nil, fmt.Errorf("unsupported instruction %q", op)
	}
	return in, nil
}

func parseCall(in *inst, rest string, mod *irModule) error {
	rest = strings.TrimSpace(rest)
	if strings.HasPrefix(rest, "tail ") || strings.HasPrefix(rest, "musttail ") || strings.HasPrefix(rest, "notail ") {
		rest = strings.TrimSpace(rest[strings.IndexByte(rest, ' ')+1:])
	}
	// Find callee marker at top level: @, %, or asm "
	inStr := false
	depth := 0
	calleePos := -1
	for i := 0; i < len(rest); i++ {
		c := rest[i]
		if c == '"' && (i == 0 || rest[i-1] != '\\') {
			inStr = !inStr
			continue
		}
		if inStr {
			continue
		}
		if depth == 0 {
			if c == '@' || c == '%' {
				calleePos = i
				break
			}
			if strings.HasPrefix(rest[i:], "asm ") || strings.HasPrefix(rest[i:], "asm\"") {
				calleePos = i
				break
			}
		}
		if c == '(' || c == '[' || c == '{' {
			depth++
		} else if c == ')' || c == ']' || c == '}' {
			depth--
		}
	}
	if calleePos < 0 {
		return fmt.Errorf("call without callee: %s", rest)
	}
	retToks := strings.Fields(strings.TrimSpace(rest[:calleePos]))
	retType, err := parseReturnType(retToks, mod)
	if err != nil {
		return err
	}
	in.typ = retType
	calleeText := rest[calleePos:]
	if strings.HasPrefix(calleeText, "asm") {
		in.isAsm = true
		afterAsm := strings.TrimSpace(calleeText[3:])
		for afterAsm != "" && !strings.HasPrefix(afterAsm, "\"") {
			sp := strings.IndexAny(afterAsm, " \t")
			if sp < 0 {
				return fmt.Errorf("bad asm call")
			}
			afterAsm = strings.TrimSpace(afterAsm[sp+1:])
		}
		if !strings.HasPrefix(afterAsm, "\"") {
			return fmt.Errorf("bad asm call")
		}
		// parse first quoted string
		end := 1
		for end < len(afterAsm) {
			if afterAsm[end] == '"' && afterAsm[end-1] != '\\' {
				break
			}
			end++
		}
		in.asmText = string(unescapeIRString(afterAsm[1:end]))
		afterAsm = strings.TrimSpace(afterAsm[end+1:])
		// skip constraint string
		if strings.HasPrefix(afterAsm, ",") {
			afterAsm = strings.TrimSpace(afterAsm[1:])
		}
		if strings.HasPrefix(afterAsm, "\"") {
			end2 := 1
			for end2 < len(afterAsm) {
				if afterAsm[end2] == '"' && afterAsm[end2-1] != '\\' {
					break
				}
				end2++
			}
			afterAsm = strings.TrimSpace(afterAsm[end2+1:])
		}
		open := strings.IndexByte(afterAsm, '(')
		if open < 0 {
			return fmt.Errorf("bad asm call args")
		}
		argsText, err := extractParenContent(afterAsm, open)
		if err != nil {
			return err
		}
		return parseCallArgs(in, argsText, mod)
	}
	if strings.HasPrefix(calleeText, "@") {
		nameEnd := 1
		for nameEnd < len(calleeText) && calleeText[nameEnd] != '(' && calleeText[nameEnd] != ' ' {
			nameEnd++
		}
		in.calleeName = calleeText[1:nameEnd]
		open := strings.IndexByte(calleeText[nameEnd:], '(')
		if open < 0 {
			return fmt.Errorf("call @%s missing args", in.calleeName)
		}
		open += nameEnd
		argsText, err := extractParenContent(calleeText, open)
		if err != nil {
			return err
		}
		return parseCallArgs(in, argsText, mod)
	}
	// indirect call: %reg(...)
	nameEnd := 1
	for nameEnd < len(calleeText) && calleeText[nameEnd] != '(' && calleeText[nameEnd] != ' ' {
		nameEnd++
	}
	regName := calleeText[1:nameEnd]
	in.callee = operand{kind: opReg, reg: regName, typ: &ptrType{}}
	in.hasCallee = true
	open := strings.IndexByte(calleeText[nameEnd:], '(')
	if open < 0 {
		return fmt.Errorf("indirect call missing args")
	}
	open += nameEnd
	argsText, err := extractParenContent(calleeText, open)
	if err != nil {
		return err
	}
	return parseCallArgs(in, argsText, mod)
}

func extractParenContent(s string, open int) (string, error) {
	depth := 0
	inStr := false
	for i := open; i < len(s); i++ {
		c := s[i]
		if c == '"' && (i == 0 || s[i-1] != '\\') {
			inStr = !inStr
			continue
		}
		if inStr {
			continue
		}
		if c == '(' {
			depth++
		} else if c == ')' {
			depth--
			if depth == 0 {
				return s[open+1 : i], nil
			}
		}
	}
	return "", fmt.Errorf("unbalanced parentheses")
}

func parseCallArgs(in *inst, argsText string, mod *irModule) error {
	argsText = strings.TrimSpace(argsText)
	if argsText == "" {
		return nil
	}
	for _, part := range splitTopLevel(argsText, ',') {
		part = strings.TrimSpace(part)
		if part == "" || part == "..." {
			continue
		}
		arg, err := parseTypedOperand(part, mod)
		if err != nil {
			return err
		}
		in.args = append(in.args, arg)
	}
	return nil
}

func parseSwitch(in *inst, rest string, mod *irModule) error {
	// switch <ty> <val>, label %default [ <ty> <c>, label %lbl ... ]
	brIdx := strings.Index(rest, "[")
	if brIdx < 0 {
		return fmt.Errorf("bad switch")
	}
	head := strings.TrimSpace(rest[:brIdx])
	parts := splitTopLevel(head, ',')
	if len(parts) != 2 {
		return fmt.Errorf("bad switch head")
	}
	val, err := parseTypedOperand(parts[0], mod)
	if err != nil {
		return err
	}
	in.typ = val.typ
	in.operands = []operand{val}
	in.switchDefault = strings.TrimPrefix(strings.TrimSpace(strings.TrimPrefix(strings.TrimSpace(parts[1]), "label ")), "%")
	body := strings.TrimSpace(rest[brIdx:])
	if !strings.HasPrefix(body, "[") || !strings.HasSuffix(body, "]") {
		return fmt.Errorf("bad switch body")
	}
	body = strings.TrimSpace(body[1 : len(body)-1])
	if body == "" {
		return nil
	}
	// split into pairs: <ty> <const>, label %x
	toks := splitTopLevel(body, ',')
	for i := 0; i+1 < len(toks); i += 2 {
		cv, err := parseTypedOperand(toks[i], mod)
		if err != nil {
			return err
		}
		lbl := strings.TrimPrefix(strings.TrimSpace(strings.TrimPrefix(strings.TrimSpace(toks[i+1]), "label ")), "%")
		in.switchCases = append(in.switchCases, switchCase{val: cv.imm, label: lbl})
	}
	return nil
}
