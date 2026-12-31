/*
 * Test driver for the biolinux BusyBox slice.
 *
 * These functions are real BusyBox 1.37.0 libbb code
 * (skip_whitespace.c, str_tolower.c, trim.c, compare_string_array.c,
 *  strrstr.c, safe_strncpy.c, endofname.c, nuke_str.c), compiled by clang
 * to LLVM IR and linked with the real Linux v6.12 lib/string.c functions
 * they call (strlen, strcmp, strncmp, strstr, strncpy) plus the bio
 * runtime memmove helper.
 */

typedef unsigned long size_t;

extern long bio_write(const char *buf, long len);
extern void bio_exit(long code);

extern size_t strlen(const char *s);
extern char *skip_whitespace(const char *s);
extern char *skip_non_whitespace(const char *s);
extern char *str_tolower(char *str);
extern char *trim(char *s);
extern char *is_prefixed_with(const char *string, const char *key);
extern char *is_suffixed_with(const char *string, const char *key);
extern char *strrstr(const char *haystack, const char *needle);
extern char *safe_strncpy(char *dst, const char *src, size_t size);
extern void overlapping_strcpy(char *dst, const char *src);
extern const char *endofname(const char *name);
extern void nuke_str(char *str);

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

int main(void)
{
	char buf[32];
	const char *hay = "one two one three one";
	char *p;

	putstr("skip_whitespace=");
	putstr(skip_whitespace("  \t linux"));
	putstr("\n");

	putstr("skip_non_whitespace=");
	putstr(skip_non_whitespace("kernel command line"));
	putstr("\n");

	overlapping_strcpy(buf, "LiNuX-1.37");
	str_tolower(buf);
	putstr("str_tolower=");
	putstr(buf);
	putstr("\n");

	overlapping_strcpy(buf, "  busybox  ");
	trim(buf);
	putstr("trim=[");
	putstr(buf);
	putstr("]\n");

	p = is_prefixed_with("linux-6.12", "linux-");
	putstr("is_prefixed_with=");
	putstr(p ? p : "(null)");
	putstr("\n");
	line("is_prefixed_miss=", is_prefixed_with("busybox", "linux-") ? 1 : 0);

	p = is_suffixed_with("busybox-1.37.0.tar", ".tar");
	putstr("is_suffixed_with=");
	putstr(p ? p : "(null)");
	putstr("\n");

	p = strrstr(hay, "one");
	line("strrstr_offset=", p ? (long)(p - hay) : -1);

	safe_strncpy(buf, "a very long string", 8);
	putstr("safe_strncpy=[");
	putstr(buf);
	putstr("]\n");

	overlapping_strcpy(buf, "overlap-ok");
	putstr("overlapping_strcpy=");
	putstr(buf);
	putstr("\n");

	p = (char *)endofname("PATH=/bin");
	putstr("endofname=");
	putstr(p);
	putstr("\n");

	overlapping_strcpy(buf, "secret");
	nuke_str(buf);
	line("nuke_str_len=", (long)strlen(buf));

	putstr("busybox-libbb: done\n");
	bio_exit(0);
	return 0;
}
