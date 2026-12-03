# System call errors

## errno
How does a system call report an error?
---
The libc wrapper returns -1 (or NULL) and sets `errno` to an error number.
`perror` and `strerror` give its text. strace shows it as `= -1 ENOENT (...)`.

## common
ENOENT, EACCES, EPERM: what does each mean?
---
- **ENOENT** (2): no such file or folder.
- **EACCES** (13): file permissions say no.
- **EPERM** (1): the operation needs a privilege you lack, such as a capability
  or ownership.

## more (medium)
EBADF, EEXIST, EINVAL, ENOSPC, EMFILE?
---
EBADF: not an open fd. EEXIST: already exists. EINVAL: a bad argument. ENOSPC:
the disk is full. EMFILE: the process hit its open-file limit.

## eintr (medium)
What is EINTR?
---
A blocking call returned because a signal handler ran. The program must retry,
unless the handler was installed with `SA_RESTART`, which restarts most calls
by itself.

## eagain (medium)
What does EAGAIN (EWOULDBLOCK) mean?
---
The fd is non-blocking (`O_NONBLOCK`) and the call would have to wait: no data
to read, or no room to write. Try again when poll says it's ready.

## blocking
Blocking vs non-blocking I/O?
---
A blocking `read` sleeps until data comes. A non-blocking one returns EAGAIN at
once, so one thread can handle many fds with poll or epoll.

## poll-epoll (medium)
select, poll, epoll?
---
All wait until one of many fds is ready. select and poll pass the whole list on
every call (POSIX); epoll registers fds once and returns only the ready ones
(Linux only), so it scales to many connections.

## syscall (medium)
What is a system call?
---
A request from a program to the kernel (open, read, fork...), made with a
special CPU instruction (`syscall` on x86-64). libc functions wrap them;
`strace` shows them.
