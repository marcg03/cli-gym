The running program `waiter` loops until its global `ready` is non-zero. Attach to
it with gdb and set `ready` to 1, so it carries on and writes `/root/done.txt`.
