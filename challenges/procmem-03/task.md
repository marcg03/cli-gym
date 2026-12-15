The running program `guard` (binary `/tmp/.gym/guard`) checks `token_ok()` every
second and only writes `/root/done.txt` when it succeeds, which never happens.
There is no gdb here, and the file `/tmp/.gym/guard` must not change. Patch the
machine code of the running process so that it writes `/root/done.txt`.
