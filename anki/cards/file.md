## how (medium)
How does `file` decide what a file is, and does it ever run the file?
---
It never runs it. libmagic (userspace) reads the first bytes and matches them
against the magic database (`/usr/share/misc/magic`, compiled `magic.mgc`):
ELF header, `#!` line, gzip signature..., then falls back to text tests
(encoding, line endings). The extension doesn't count. `--mime-type` prints
`application/x-executable` style types; `-b` drops the file name.

## safety (hard, react)
Is it safe to run `file` on an untrusted executable?
---
Safer than `ldd` (which can run code), but not risk-free: the danger is a
bug in libmagic's parsers fed hostile bytes (there have been CVEs in its ELF
and CDF code). Newer `file` sandboxes itself: 5.48 sets no_new_privs and a
Landlock ruleset before reading anything (strace shows
`landlock_restrict_self`); some distro builds use seccomp instead, which
`-S` (`--no-sandbox`) turns off. Keep it up to date, and inspect hostile
files in a VM or container.

## uncompress (medium, react)
What does `file -z` do, and what extra risk does it bring?
---
`-z` looks inside compressed files: `t.xz: ASCII text (XZ compressed data)`.
`-Z` prints only the inner type. gzip is decompressed in-process (zlib), but
for xz, bzip2 and others file 5.48 runs the external decompressor (`xz -cd`)
from PATH on the data, under its sandbox. More parsers see hostile
bytes, so leave `-z` off for untrusted input unless you need it.
