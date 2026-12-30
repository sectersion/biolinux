/*
 * Test driver for the biolinux kernel-lib genome.
 *
 * Everything called through the "kernel" externs below is real Linux v6.12
 * code (lib/string.c, lib/ctype.c, lib/sort.c, lib/list_sort.c, lib/rbtree.c,
 * lib/math/gcd.c, lib/math/lcm.c, lib/math/int_sqrt.c), compiled by clang to
 * LLVM IR and lowered to the bio ISA.
 *
 * bio_write / bio_exit are the two host hooks that lower to cell syscalls.
 */

typedef unsigned long size_t;

extern long bio_write(const char *buf, long len);
extern void bio_exit(long code);

extern size_t strlen(const char *s);
extern int strcmp(const char *a, const char *b);
extern int strncmp(const char *a, const char *b, size_t n);
extern char *strcpy(char *dst, const char *src);
extern char *strncpy(char *dst, const char *src, size_t n);
extern char *strstr(const char *hay, const char *needle);
extern char *strchr(const char *s, int c);
extern char *strrchr(const char *s, int c);
extern size_t strnlen(const char *s, size_t n);
extern int strcasecmp(const char *a, const char *b);
extern int memcmp(const void *a, const void *b, size_t n);
extern char *strsep(char **sp, const char *delim);
extern void sort(void *base, size_t num, size_t size, void *cmp, void *swap);
extern void list_sort(void *priv, void *head, void *cmp);
extern void rb_insert_color(void *node, void *root);
extern void *rb_first(void *root);
extern void *rb_next(void *node);
extern unsigned long gcd(unsigned long a, unsigned long b);
extern unsigned long lcm(unsigned long a, unsigned long b);
extern unsigned long int_sqrt(unsigned long x);

static void putstr(const char *s)
{
	long n = 0;
	while (s[n])
		n++;
	bio_write(s, n);
}

static void putnum(long v)
{
	char buf[24];
	int i = 0;
	unsigned long u;

	if (v < 0) {
		bio_write("-", 1);
		u = (unsigned long)(-v);
	} else {
		u = (unsigned long)v;
	}
	if (u == 0) {
		bio_write("0", 1);
		return;
	}
	while (u > 0) {
		buf[i++] = (char)('0' + (u % 10));
		u = u / 10;
	}
	while (i > 0) {
		i--;
		bio_write(&buf[i], 1);
	}
}

static void line(const char *label, long value)
{
	putstr(label);
	putnum(value);
	putstr("\n");
}

static int cmp_int(const void *a, const void *b)
{
	int x = *(const int *)a;
	int y = *(const int *)b;
	if (x < y)
		return -1;
	if (x > y)
		return 1;
	return 0;
}

struct list_head {
	struct list_head *next;
	struct list_head *prev;
};

struct lnode {
	struct list_head list;
	int val;
};

static int list_cmp(void *priv, void *a, void *b)
{
	struct lnode *na = (struct lnode *)a;
	struct lnode *nb = (struct lnode *)b;
	(void)priv;
	if (na->val < nb->val)
		return -1;
	if (na->val > nb->val)
		return 1;
	return 0;
}

struct rb_node {
	unsigned long parent_color;
	struct rb_node *right;
	struct rb_node *left;
};

struct rb_root {
	struct rb_node *node;
};

struct tnode {
	struct rb_node node;
	int val;
};

static void tree_insert(struct rb_root *root, struct tnode *item)
{
	struct rb_node **link = &root->node;
	struct rb_node *parent = (struct rb_node *)0;
	while (*link) {
		parent = *link;
		struct tnode *cur = (struct tnode *)parent;
		if (item->val < cur->val)
			link = &parent->left;
		else
			link = &parent->right;
	}
	item->node.parent_color = (unsigned long)parent;
	item->node.left = (struct rb_node *)0;
	item->node.right = (struct rb_node *)0;
	*link = &item->node;
	rb_insert_color(&item->node, root);
}

static void test_strings(void)
{
	char buf[32];
	char *p;
	char *cur;

	line("strlen(linux)=", (long)strlen("linux"));
	line("strcmp(abc,abd)=", (long)strcmp("abc", "abd"));
	line("strncmp(kernel,kerning,4)=", (long)strncmp("kernel", "kerning", 4));
	line("strnlen(abcdef,3)=", (long)strnlen("abcdef", 3));
	line("strcasecmp(Linux,LINUX)=", (long)strcasecmp("Linux", "LINUX"));

	strcpy(buf, "booting");
	line("strcpy len=", (long)strlen(buf));
	line("strchr(boot,o)=", (long)(strchr(buf, 'o') - buf));
	line("strrchr(boot,o)=", (long)(strrchr(buf, 'o') - buf));

	p = strstr("linux kernel command line", "command");
	if (p)
		putstr("strstr=");
	else
		putstr("strstr=notfound");
	if (p) {
		putstr(p);
		putstr("\n");
	} else {
		putstr("\n");
	}

	line("memcmp(ab,ac,2)=", (long)memcmp("ab", "ac", 2));
	line("memcmp(same,4)=", (long)memcmp("same", "same", 4));

	cur = "foo=bar,baz=qux";
	putstr("strsep=");
	while ((p = strsep(&cur, ",")) != (char *)0) {
		putstr(p);
		putstr("|");
	}
	putstr("\n");
}

static void test_sort(void)
{
	int nums[8];
	int i;

	nums[0] = 42;
	nums[1] = 7;
	nums[2] = 19;
	nums[3] = 3;
	nums[4] = 99;
	nums[5] = 1;
	nums[6] = 55;
	nums[7] = 8;
	sort(nums, 8, sizeof(int), (void *)cmp_int, (void *)0);
	putstr("sort=");
	for (i = 0; i < 8; i++) {
		if (i)
			putstr(",");
		putnum(nums[i]);
	}
	putstr("\n");
}

static void test_list_sort(void)
{
	struct lnode nodes[6];
	struct list_head head;
	int vals[6];
	int i;

	vals[0] = 5;
	vals[1] = 2;
	vals[2] = 9;
	vals[3] = 1;
	vals[4] = 7;
	vals[5] = 3;
	head.next = &head;
	head.prev = &head;
	for (i = 0; i < 6; i++) {
		nodes[i].val = vals[i];
		nodes[i].list.next = head.next;
		nodes[i].list.prev = &head;
		head.next->prev = &nodes[i].list;
		head.next = &nodes[i].list;
	}
	list_sort((void *)0, &head, (void *)list_cmp);
	putstr("list_sort=");
	for (struct list_head *it = head.next; it != &head; it = it->next) {
		struct lnode *n = (struct lnode *)it;
		if (it != head.next)
			putstr(",");
		putnum(n->val);
	}
	putstr("\n");
}

static void test_rbtree(void)
{
	struct tnode nodes[7];
	struct rb_root root;
	int vals[7];
	int i;

	vals[0] = 10;
	vals[1] = 5;
	vals[2] = 15;
	vals[3] = 3;
	vals[4] = 7;
	vals[5] = 12;
	vals[6] = 20;
	root.node = (struct rb_node *)0;
	for (i = 0; i < 7; i++) {
		nodes[i].val = vals[i];
		tree_insert(&root, &nodes[i]);
	}
	putstr("rbtree=");
	i = 0;
	for (struct rb_node *n = rb_first(&root); n; n = rb_next(n)) {
		struct tnode *t = (struct tnode *)n;
		if (i++)
			putstr(",");
		putnum(t->val);
	}
	putstr("\n");
}

int main(void)
{
	test_strings();
	test_sort();
	test_list_sort();
	test_rbtree();
	line("gcd(48,18)=", (long)gcd(48, 18));
	line("lcm(4,6)=", (long)lcm(4, 6));
	line("int_sqrt(144)=", (long)int_sqrt(144));
	putstr("kernel-lib: done\n");
	bio_exit(0);
	return 0;
}
