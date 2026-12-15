# ls

## long-columns
What are the columns of `ls -l`?
---
Type and mode (`-rwxr-x---`, plus `+` for ACLs or `.` for SELinux), hard link
count, owner, group, size in bytes, modification time, name (`-> target` for
symlinks). `total` at the top is disk use in KiB-blocks.

## type-char
What does the first character of `ls -l` mean?
---
`-` regular file, `d` folder, `l` symlink, `c` character device, `b` block
device, `p` named pipe, `s` socket.

## hidden
`-a` vs `-A`?
---
`-a` shows names starting with `.`, including `.` and `..`; `-A` the same
without `.` and `..`.

## sorting
How can ls sort?
---
Default by name (locale collation). `-t` modification time (newest first),
`-S` size (biggest first), `-X` extension, `-v` natural/version, `-U` none
(directory order). `-r` reverses any of them. `--sort=time|size|extension|
version|none|width` spells them out.

## time-kind (medium)
Which time does `ls -l` show, and how do you see the others?
---
Modification time. `-u` shows (and with `-t` sorts by) access time, `-c`
status change time, `--time=birth` creation time where the filesystem has it.
`--full-time` or `--time-style=+%F %T` show the exact time.

## sizes
`-h`, `-s`, `--si`, `-k`?
---
`-h` human sizes in powers of 1024 (`4.0K`); `--si` powers of 1000; `-s`
adds the disk use (allocated blocks) before each name; `-k` makes that in KiB.

## dir-itself (medium)
`ls -d` and `ls -ld dir`?
---
`-d` lists folders themselves, not their contents: `ls -ld /tmp` shows the
folder's own mode; `ls -d */` lists only the folders here.

## numeric-inode (medium)
`-i`, `-n`, `-L`?
---
- `-i`: inode number before each name.
- `-n`: like `-l` with numeric user and group IDs.
- `-L`: show what symlinks point to instead of the links.

## one-per-line (react)
Why does ls print columns on screen but one name per line in a pipe?
---
ls checks whether stdout is a terminal: columns (`-C`) and quoting/colours for
a terminal, one per line (`-1`) for anything else. `-1` and `-C` force either.

## quoting (medium, react)
Why does ls show `'a b'` with quotes on screen?
---
Since coreutils 8.25, on a terminal ls quotes names with spaces or special
characters (`--quoting-style=shell-escape`) so you can paste them. `-N`
(literal) turns it off; pipes get the raw name.

## classify (medium)
`-F`, `-p` and `--color`?
---
`-F` appends `/` to folders, `*` to executables, `@` to symlinks, `|` to pipes,
`=` to sockets; `-p` only the `/`. `--color=auto` colours on a terminal using
`LS_COLORS`.

## parse-ls (medium, react)
Why not loop over `$(ls)` in scripts?
---
Names can contain spaces, newlines and glob characters: word splitting breaks
them up, and the display format isn't stable. Use a glob (`for f in *`) or
`find -print0`.
