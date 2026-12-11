# seccomp

## what
What is seccomp?
---
A kernel feature that filters a process's system calls. Strict mode allows only
`read`, `write`, `_exit` and `sigreturn`; filter mode runs a BPF program on each
call, which can allow it, fail it with an errno, log it, trap or kill.

## status
How do you see a process's seccomp mode?
---
`Seccomp:` in `/proc/PID/status`: 0 none, 1 strict, 2 filter
(`Seccomp_filters:` counts them).

## nnp (medium)
Why does loading a seccomp filter need `no_new_privs` (or `CAP_SYS_ADMIN`)?
---
Otherwise a user could filter calls of a setuid program it then runs (make
`setuid()` fail silently) and trick it. With no_new_privs, setuid bits no longer
apply.

## inherit (medium)
Can a seccomp filter be removed?
---
No: filters are inherited across fork and exec and only more can be added. The
strictest answer of all filters wins.

## sigsys (medium, react)
A process dies with "Bad system call" (status 159). What happened?
---
Its seccomp filter killed it with `SIGSYS` for a forbidden call. The audit log
(`journalctl -k`, `type=SECCOMP`) or `strace -f` names the call.

## libseccomp (medium)
How do programs usually write seccomp filters?
---
With libseccomp (`seccomp_rule_add`), which builds the BPF; systemd
(`SystemCallFilter=`), Docker and podman (JSON profiles) and nsjail (Kafel) wrap
it in their own syntax.

## user-notify (hard)
What is seccomp user notification?
---
`SECCOMP_RET_USER_NOTIF`: the call is paused and a supervisor process gets it
on a file descriptor, then decides or performs it for the sandboxed process.
Containers use it to emulate `mount` or `mknod`.
