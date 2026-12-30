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

## gives-back (hard)
`{ X; cat; } < file`: X only needs the first line. Which programs leave the rest
for `cat`, and what changes on a pipe?
---
Programs read a block, usually past what they need. On a **file** some move the
position back (`lseek`) before they exit:

- Give back: `head -n 1`, `sed 1q`, `grep -m1`.
- Don't: `awk 'NR==1{exit}'`, `grep -q`. `zstd`, `gzip` and `sort` read to the end
  anyway.

On a **pipe** nobody can give back. Only programs that never read too far are safe:
the shell's `read`, `sed -u 1q`, `head -c N`.

## read-bytewise (medium)
Why does the shell's `read` never take more than its line, even from a pipe?
---
On a pipe it asks the kernel for one byte at a time and stops at the newline, since
it couldn't give extra bytes back and the next command shares the same stdin. That
is slow but exact. On a file, bash reads a block and moves the position back.

## dev-stdin-reopens (hard, react)
`{ read -r a; head -n 1 /dev/stdin; } < file` prints line 1 again, not line 2. Why?
---
On Linux, opening `/dev/stdin` (or `/dev/fd/N`, `/proc/self/fd/N`) when it is a
regular file opens that file anew, with its own position at 0. Without the file
name, `head -n 1` uses the inherited fd and prints line 2.

On a pipe there is no position, so opening it again gives the same stream.
