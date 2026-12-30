package main

import (
	"fmt"
	"strings"
)

// The kernel is the cell cycle. Each process is a cell; fork is mitosis,
// wait4 blocks the parent until a daughter undergoes apoptosis, kill is a
// signal molecule, and the scheduler hands out ribosome time slices.

type cellState int

const (
	stateReady cellState = iota
	stateRunning
	stateWaiting
	stateZombie
	stateDead
)

func (s cellState) String() string {
	switch s {
	case stateReady, stateRunning, stateWaiting:
		return "alive"
	case stateZombie:
		return "zombie"
	default:
		return "dead"
	}
}

type cell struct {
	pid            int
	ppid           int
	vm             *vm
	state          cellState
	exitCode       int64
	exitReason     string
	waitPID        int
	pendingSignals int
	yielded        bool
}

type event struct {
	kind string
	pid  int
	text string
}

type traceEntry struct {
	pid  int
	pc   int
	text string
}

type kernelOptions struct {
	sliceSize  int
	maxCells   int
	maxSteps   int
	trace      bool
	traceLimit int
}

type kernel struct {
	cells        map[int]*cell
	order        []int
	nextPID      int
	ready        []int
	console      strings.Builder
	events       []event
	sliceSize    int
	maxCells     int
	maxSteps     int
	totalSteps   int
	forks        int
	maxLive      int
	stepLimit    bool
	traceEnabled bool
	traceLimit   int
	trace        []traceEntry
}

type processInfo struct {
	pid      int
	ppid     int
	state    string
	exitCode int64
	steps    int
	syscalls int
}

type simResult struct {
	console    string
	events     []event
	processes  []processInfo
	totalSteps int
	forks      int
	maxLive    int
	status     string
	trace      []traceEntry
	traceLimit int
}

func newKernel(img *bioImage, opts kernelOptions) *kernel {
	if opts.sliceSize <= 0 {
		opts.sliceSize = 4096
	}
	if opts.maxCells <= 0 {
		opts.maxCells = 32
	}
	if opts.maxSteps <= 0 {
		opts.maxSteps = 5_000_000
	}
	if opts.traceLimit <= 0 {
		opts.traceLimit = 200
	}
	k := &kernel{
		cells:        map[int]*cell{},
		nextPID:      1,
		sliceSize:    opts.sliceSize,
		maxCells:     opts.maxCells,
		maxSteps:     opts.maxSteps,
		traceEnabled: opts.trace,
		traceLimit:   opts.traceLimit,
	}
	root := &cell{pid: 1, ppid: 0, vm: newVM(img.code, img.data, img.entry), state: stateReady}
	k.cells[1] = root
	k.order = append(k.order, 1)
	k.ready = append(k.ready, 1)
	k.events = append(k.events, event{
		kind: "boot",
		pid:  1,
		text: "cell 1 (zygote) transcribed the genome into mRNA and began translation",
	})
	return k
}

func (k *kernel) liveCells() int {
	n := 0
	for _, c := range k.cells {
		if c.state != stateDead && c.state != stateZombie {
			n++
		}
	}
	return n
}

func (k *kernel) run() simResult {
	for len(k.ready) > 0 && !k.stepLimit {
		pid := k.ready[0]
		k.ready = k.ready[1:]
		c := k.cells[pid]
		if c == nil || c.state != stateReady {
			continue
		}
		c.state = stateRunning
		for i := 0; i < k.sliceSize; i++ {
			if c.state != stateRunning {
				break
			}
			if k.totalSteps >= k.maxSteps {
				k.stepLimit = true
				break
			}
			err := c.vm.step(k, c)
			k.totalSteps++
			if err != nil {
				sig := sigSEGV
				if f, ok := err.(*vmFault); ok {
					sig = f.signal
				}
				k.terminate(c, int64(128+sig), "fault: "+err.Error())
				break
			}
			if c.vm.halted {
				k.terminate(c, c.vm.exitCode, "halt")
				break
			}
			if c.yielded {
				c.yielded = false
				break
			}
		}
		if k.stepLimit {
			break
		}
		if c.state == stateRunning {
			c.state = stateReady
			k.ready = append(k.ready, pid)
		}
	}

	r := simResult{
		console:    k.console.String(),
		events:     k.events,
		totalSteps: k.totalSteps,
		forks:      k.forks,
		maxLive:    k.maxLive,
		status:     "ok",
		trace:      k.trace,
		traceLimit: k.traceLimit,
	}
	if k.stepLimit {
		r.status = "step-limit"
	}
	for _, pid := range k.order {
		c := k.cells[pid]
		r.processes = append(r.processes, processInfo{
			pid:      c.pid,
			ppid:     c.ppid,
			state:    c.state.String(),
			exitCode: c.exitCode,
			steps:    c.vm.steps,
			syscalls: totalSyscalls(c.vm.syscalls),
		})
	}
	return r
}

func totalSyscalls(m map[int]int) int {
	n := 0
	for _, v := range m {
		n += v
	}
	return n
}

func (k *kernel) terminate(c *cell, code int64, reason string) {
	if c.state == stateDead || c.state == stateZombie {
		return
	}
	c.exitCode = code
	c.exitReason = reason
	c.state = stateZombie
	k.events = append(k.events, event{
		kind: "apoptosis",
		pid:  c.pid,
		text: fmt.Sprintf("cell %d exited (code %d, %s)", c.pid, code, reason),
	})
	for _, other := range k.cells {
		if other.ppid == c.pid && other.state != stateDead && other.state != stateZombie {
			other.ppid = 0
			if c.pid != 1 {
				if initCell, ok := k.cells[1]; ok && initCell.state != stateDead && initCell.state != stateZombie {
					other.ppid = 1
				}
			}
		}
	}
	parent := k.cells[c.ppid]
	if parent != nil && parent.state == stateWaiting && parent.waitPID == c.pid {
		parent.waitPID = 0
		parent.vm.push(c.exitCode)
		parent.state = stateReady
		c.state = stateDead
		k.ready = append(k.ready, parent.pid)
	}
}

func (k *kernel) syscall(c *cell, num int) error {
	v := c.vm
	switch num {
	case sysWrite:
		count, err := v.pop()
		if err != nil {
			return err
		}
		buf, err := v.pop()
		if err != nil {
			return err
		}
		fd, err := v.pop()
		if err != nil {
			return err
		}
		if fd != 1 && fd != 2 {
			v.push(-1)
			return nil
		}
		if count < 0 || buf < dataBase || buf+count > int64(len(v.mem)) {
			v.push(-1)
			return nil
		}
		k.console.Write(v.mem[buf : buf+count])
		v.push(count)
	case sysMmap:
		if _, err := v.pop(); err != nil {
			return err
		}
		v.push(-1)
	case sysYield:
		c.yielded = true
		v.push(0)
	case sysGetPID:
		v.push(int64(c.pid))
	case sysGetPPID:
		v.push(int64(c.ppid))
	case sysFork:
		if k.liveCells() >= k.maxCells {
			k.events = append(k.events, event{
				kind: "fork-refused",
				pid:  c.pid,
				text: fmt.Sprintf("fork refused: petri dish is full (%d cells)", k.maxCells),
			})
			v.push(-1)
			return nil
		}
		k.nextPID++
		childPID := k.nextPID
		childVM := v.clone()
		childVM.push(0)
		child := &cell{pid: childPID, ppid: c.pid, vm: childVM, state: stateReady}
		k.cells[childPID] = child
		k.order = append(k.order, childPID)
		k.forks++
		if live := k.liveCells(); live > k.maxLive {
			k.maxLive = live
		}
		k.ready = append(k.ready, childPID)
		k.events = append(k.events, event{
			kind: "mitosis",
			pid:  c.pid,
			text: fmt.Sprintf("cell %d divided -> cell %d", c.pid, childPID),
		})
		v.push(int64(childPID))
	case sysExit:
		code, err := v.pop()
		if err != nil {
			return err
		}
		k.terminate(c, code, "exit")
	case sysWait4:
		pid, err := v.pop()
		if err != nil {
			return err
		}
		target := k.cells[int(pid)]
		if target == nil || target.ppid != c.pid || int(pid) == c.pid {
			v.push(-1)
			return nil
		}
		switch target.state {
		case stateZombie:
			target.state = stateDead
			v.push(target.exitCode)
		case stateDead:
			v.push(target.exitCode)
		default:
			c.state = stateWaiting
			c.waitPID = int(pid)
		}
	case sysKill:
		sig, err := v.pop()
		if err != nil {
			return err
		}
		pid, err := v.pop()
		if err != nil {
			return err
		}
		target := k.cells[int(pid)]
		if target == nil || target.state == stateDead || target.state == stateZombie {
			v.push(-1)
			return nil
		}
		if sig == sigKILL || sig == sigTERM {
			k.terminate(target, int64(128+sig), "signal "+signalName(int(sig)))
		} else {
			target.pendingSignals++
			k.events = append(k.events, event{
				kind: "signal",
				pid:  c.pid,
				text: fmt.Sprintf("cell %d delivered signal %d to cell %d", c.pid, sig, pid),
			})
		}
		v.push(0)
	default:
		v.push(-1)
	}
	return nil
}
