# exec

## execve
What does `execve()` do?
---
Replaces the program running in the process with a new one. The PID stays the
same; on success it never returns. POSIX.

## keeps (medium)
What survives an `execve()`?
---
Kept: PID, parent, open fds (except close-on-exec ones), working folder, uids,
ignored signals, limits. Lost: memory, signal handlers (reset to default),
threads.

## family (medium)
How do `execl`, `execv`, `execlp`, `execvp` and `execve` differ?
---
- `l`: arguments as a list; `v`: as an array.
- `p`: searches `PATH`.
- `e`: takes the environment explicitly.

All end in the `execve` system call.

## setuid
What does the setuid bit do at exec?
---
The process gets the file owner's user ID as its effective uid; the real uid
stays the caller's. Linux ignores it on scripts, on `nosuid` mounts and with
`no_new_privs`.

## real-effective (medium)
What are the real, effective and saved user IDs?
---
- **Real**: who started the process.
- **Effective**: what permission checks use.
- **Saved**: lets a setuid program drop privileges and take them back.
