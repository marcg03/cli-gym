# lsof

## what-for
What does lsof list, and where does it get it?
---
Open files of processes, where "file" covers regular files, folders,
devices, pipes, sockets and memory-mapped libraries. It reads `/proc/PID/fd`,
`fdinfo`, `maps` and `/proc/net/*`; the kernel keeps the open file tables.
Without root you only see your own processes (others give permission
warnings).

## columns
What are lsof's default columns?
---
COMMAND (name, 9 chars), PID, USER, FD, TYPE, DEVICE (major,minor),
SIZE/OFF (size, or offset like `0t0`), NODE (inode, or TCP/UDP), NAME (path,
address, or `pipe`). `-K` adds TID and TASKCMD for threads, `-R` adds PPID,
`+L` adds NLINK.

## fd-column
What do `cwd`, `rtd`, `txt`, `mem`, `3u`, `1w` mean in the FD column?
---
- `cwd` working folder, `rtd` root folder, `txt` the program, `mem` a
  memory-mapped file (libraries), `DEL` a deleted mapped file.
- A number is a file descriptor, followed by its mode: `r` read, `w` write,
  `u` both. A lock letter may follow (`W` whole-file write lock).

## type-column
Which values show up in lsof's TYPE column?
---
`REG` regular file, `DIR` folder, `CHR` character device (tty, /dev/null),
`BLK` block device, `FIFO` pipe, `unix` Unix socket, `IPv4`/`IPv6` network
socket, `sock` socket of another kind, `a_inode` anonymous inode (eventfd,
epoll, timerfd), `unknown` when lsof can't read it.

## or-and (react)
Why does `lsof -c nginx -i` list far more than nginx's sockets?
---
Selection options are ORed by default: every nginx file, plus every network
file of any process. `-a` ANDs them all: `lsof -a -c nginx -i`. `-d` is a
selection too (`lsof -p PID -d 1` lists fd 1 of every process). Exclusions
with `^` (`-u ^root`) always narrow.

## select-process
How do you select processes in lsof?
---
- `-p PID[,PID]` (`^PID` excludes), `-g PGID`.
- `-c NAME`: command names that START with NAME (`-c ssh` also gets sshd and
  ssh-agent). `-c /^ssh$/` for a regex, exact here.
- `-u USER` (`-u ^root` excludes root).
- Give files or folders as plain arguments: `lsof /var/log/app.log`.

## dir-search
`lsof DIR` vs `+d DIR` vs `+D DIR`?
---
- `lsof DIR`: only the folder itself open (as a working folder, say).
- `+d DIR`: DIR and the files directly inside it.
- `+D DIR`: DIR and everything below it, recursively (slow on big trees).
- On a mount point, `lsof /mnt` lists everything open on that file system:
  what blocks `umount` ("target is busy").

## fd-select
How do you pick file descriptors in lsof?
---
`-d LIST`: `-d 0-2` (stdin, stdout, stderr), `-d cwd`, `-d txt`, `-d
'^mem,^txt'` (all but libraries and the program). Useful with `-a -p PID` to
see what a process writes to: `lsof -a -p PID -d 1`.

## terse
What does `lsof -t` print, and what is it for?
---
Only PIDs, one per line, no header, no warnings: made for `kill $(lsof -t
/mnt)` and other command substitution. Combine with any selection.

## network
How do you select network files with lsof?
---
`-i` alone: all IPv4 and IPv6 sockets. Then `-i [4|6][PROTO][@HOST][:PORT]`:
`-i :22`, `-i TCP:443`, `-i UDP:5353`, `-i @10.0.0.5`, `-i 4`,
`-i TCP:8000-8100`. A port matches either end of a connection.

## state
How do you filter TCP sockets by state in lsof?
---
`-s TCP:LISTEN` (servers), `-s TCP:ESTABLISHED`, `-s TCP:^LISTEN` (all but
listeners), together with `-i`: `lsof -iTCP -sTCP:LISTEN` shows every
listening TCP port. Without the state, `-i :8080` includes connected
clients and accepted connections.

## numeric
Why is `lsof -i` slow, and how do you speed it up?
---
It resolves every address to a host name (DNS) and every port to a service
name (`localhost:http-alt`). `-n`: numeric addresses, `-P`: numeric ports.
`lsof -nP -i` is the usual form.

## deleted (react)
How do you find deleted files that still use disk space?
---
`lsof +L1`: open files with link count below 1 (adds an NLINK column; NAME
ends in `(deleted)`). The space comes back when the last process closes it:
restart or reload the holder, or empty it through `/proc/PID/fd/N` (`: >
/proc/PID/fd/N`). A file with another hard link isn't freed and isn't listed.

## unix
How do you list Unix sockets and see who is on the other end of a pipe?
---
- `-U`: Unix domain sockets only.
- `+E` / `-E`: show endpoints; a pipe's NAME becomes `pipe 4534,sleep,1w`
  (PID, command, FD of the other end). Works for pipes, Unix sockets, ptys.

## repeat
How do you make lsof watch a file over time?
---
`-r N`: repeat every N seconds forever, printing `=======` between rounds.
`+r N`: repeat until nothing is found (until the file is closed).
`lsof -r 2 -a -p PID -i` watches a process's connections.

## field-output (medium)
What is `lsof -F` for?
---
Machine-readable output: one field per line, prefixed by a letter: `p`
PID, `c` command, `f` FD, `a` access, `t` type, `n` name. `-F pcn` picks
fields. Parse it in scripts instead of the padded columns:
`lsof -a -p PID -Fn | sed -n 's/^n//p'`.

## quiet-hang (medium, react)
lsof hangs or prints `WARNING: can't stat() fuse... file system`. Why, and
what helps?
---
lsof calls stat() on every mount and file, and an unreachable NFS server or a
FUSE mount it may not read blocks or refuses. `-w` hides warnings, `-b`
avoids kernel calls that can block. Limit the search with `-p`, `-c` or a
path.

## exit-status
What exit status does lsof return?
---
1 when nothing matched, or when any file or selection given found nothing
(`lsof -t /etc/passwd idle.txt` exits 1 if `idle.txt` isn't open); 0
otherwise. `lsof FILE > /dev/null && echo in use`.

## fuser
What is fuser, compared to lsof?
---
psmisc's tool for one question: who uses this file, mount or port.
`fuser -v FILE` (verbose table), `fuser -m /mnt` (whole mount),
`fuser 8080/tcp`, `fuser -k FILE` (kill them; `-i` asks). PIDs go to stdout,
the rest to stderr. Smaller and faster than lsof, but fewer filters.
