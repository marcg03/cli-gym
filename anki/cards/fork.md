# fork

## fork
What does `fork()` do?
---
Creates a child that is a copy of the calling process: same memory (copy on
write), open fds, working folder and environment. It returns twice: the child's
PID in the parent, 0 in the child. POSIX.

## fork-exec
How does a shell run an external command?
---
It forks a child, sets up the redirections in the child (dup2), then the child
calls `execve` on the program while the shell waits for it.

## cow (medium)
Why is `fork()` cheap even for a big process?
---
Copy on write: parent and child share the memory pages read-only, and a page is
copied only when one of them writes to it.

## clone (medium)
What is `clone()`?
---
Linux's general call behind fork and threads: flags choose what the child shares
with the parent (memory, fds, namespaces...). A thread is a clone that shares
memory. Linux only.

## builtins
Why must `cd` and `export` be shell builtins?
---
A process can only change its own working folder and environment. An external
`cd` would change a child's, which dies at once.
