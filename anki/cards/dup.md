# File descriptors

## fd
What is a file descriptor?
---
A small number indexing the process's table of open files: 0 stdin, 1 stdout,
2 stderr. A new open gets the lowest free number.

## dup2
What does `dup2(old, new)` do?
---
Makes fd `new` refer to the same open file as `old`, closing `new` first. A
shell's `2>&1` is `dup2(1, 2)`.

## shared-offset (medium)
Two fds made by `dup` or inherited through `fork`: what do they share?
---
The open file description: the file offset and status flags. A read or seek
through one moves the other. A separate `open` of the same file has its own
offset.

## cloexec (medium)
What is close-on-exec?
---
A per-fd flag (`FD_CLOEXEC`, or `O_CLOEXEC` at open) that closes the fd on
exec, so children don't inherit it. Without it every open fd passes on.

## inherited-holder (medium, react)
You killed a service by its PID, but its port (or log file) is still in use.
Why, and how do you find the holder?
---
A child it started inherited the open fd. The kernel closes a file or socket
only when the last fd on it, in any process, is closed, so the child keeps it
open even if it never uses it. `ss -ltnp` (port) or `lsof FILE` names the
child. Prevent it with close-on-exec, or `cmd 3>&-` in a shell.
`systemctl stop` normally avoids this: it kills the service's whole cgroup.
