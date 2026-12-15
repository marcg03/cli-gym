Users on this machine can't attach a debugger to their own running programs:
as `alice`, `gdb -p` on her own `sleep` process fails with
`ptrace: Operation not permitted`, while `gdb ./prog` works. Allow it on the
running system, for every user, without giving anyone root.
