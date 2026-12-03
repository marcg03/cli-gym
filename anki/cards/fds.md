# Pipes and open files

## pipe
What is a pipe?
---
A one-way byte channel in the kernel with a read end and a write end, made by
`pipe()`. The shell's `a | b` connects a's fd 1 to b's fd 0 through one.

## pipe-buffer (medium)
How big is a pipe's buffer on Linux, and what happens when it is full?
---
64 KiB by default (16 pages; `F_SETPIPE_SZ` changes it). A writer to a full
pipe blocks until the reader takes data out.

## pipe-buf (hard)
What does `PIPE_BUF` guarantee?
---
A write of up to `PIPE_BUF` bytes (4096 on Linux) to a pipe is atomic: it is
never interleaved with other writers' data. Bigger writes may be split.

## pipe-eof (medium)
When does the reader of a pipe see end of file?
---
When every write end is closed, in every process. A forgotten open write end,
even in the reader itself, makes it wait forever.

## three-tables (hard)
fd, open file description, inode: what is each?
---
- **fd**: a number in one process's table.
- **Open file description**: the kernel's record of one `open()` (offset, flags),
  shared by dup'ed and inherited fds.
- **Inode**: the file itself.

Two `open()` calls of one file give two descriptions with separate offsets.

## lowest-fd
Which number does `open()` return?
---
The lowest fd not in use. That's why `close(1); open(file)` redirects stdout,
the old way before `dup2`.

## nofile
What limits how many files a process can open?
---
`RLIMIT_NOFILE` (`ulimit -n`, soft and hard), and system-wide
`fs.file-max`. Going over gives EMFILE, "Too many open files".

## dev-fd
What are `/dev/fd/N` and `/dev/stdin`?
---
Names for the process's own open fds (links into `/proc/self/fd`), so a program
that wants a file name can be given an fd. `<(cmd)` uses them.
