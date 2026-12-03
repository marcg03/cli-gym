# Process exit

## zombie
What is a zombie process?
---
A process that has exited but whose parent hasn't called `wait()` yet. It holds
only its PID and exit status (`Z` in `ps`). It can't be killed: the parent must
wait, or exit.

## orphan
What happens to the children of a process that exits?
---
They are reparented to PID 1 (or the nearest subreaper), which waits for them.

## wait
What does `wait()` / `waitpid()` do?
---
Blocks until a child exits, collects its exit status, and frees its PID (ends the
zombie).

## exit-status (medium)
What does exit status 137 mean? And 143?
---
128 + the signal number: 137 = killed by SIGKILL (9), 143 = SIGTERM (15).
