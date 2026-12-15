The running program `doorman` calls `badge_valid()` every second and waits until
it returns non-zero, which it never does. Attach to it with gdb and make one
call of `badge_valid` return 1, so that `doorman` carries on and writes
`/root/done.txt`.
