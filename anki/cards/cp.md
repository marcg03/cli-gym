# cp

## recursive
`cp -r` vs `cp -a`?
---
`-r` (`-R`) copies folders recursively; new files get the current time and a
mode from your umask, and symlinks inside are copied as symlinks. `-a`
(archive = `-dR --preserve=all`) also keeps mode, ownership, timestamps, xattrs
and ACLs: the faithful copy.

## preserve (medium)
`-p` vs `--preserve=LIST` vs `--no-preserve`?
---
`-p` keeps mode, ownership and timestamps. `--preserve=mode,timestamps,
ownership,links,xattr,context,all` picks attributes; `--no-preserve=mode`
drops one (useful when copying read-only files out of `/nix/store`).

## overwrite
`-i`, `-n`, `-f`, `-u`, `--update=`?
---
- `-i`: ask before overwriting.
- `-n`: never overwrite (non-portable; prefer `--update=none`).
- `-u` / `--update=older`: only if the source is newer or the target missing.
- `--update=all`: always (the default).
- `-f`: if the target can't be opened, remove it and retry.

## backup
`-b`, `--suffix`, `--backup=numbered`?
---
`-b` renames a file about to be overwritten to `name~`; `--suffix=.bak`
changes the suffix; `--backup=numbered` keeps `name.~1~`, `name.~2~`...

## symlinks (medium)
How does cp treat symlinks: `-P`, `-L`, `-H`, `-d`?
---
- Without `-r`, a symlink argument is followed: the target's content is copied.
- With `-r`, symlinks met inside are copied as symlinks (`-P`).
- `-L`: always follow; `-H`: follow only command-line ones; `-d`: copy links
  as links and keep hard links.

## links-instead (medium)
`cp -l`, `cp -s`, `--reflink`?
---
- `-l`: make hard links instead of copies.
- `-s`: make symlinks instead; the source must be an absolute path unless the
  link is made in the current folder.
- `--reflink=auto`: copy-on-write clone on btrfs/XFS (instant, shares blocks
  until changed); the default since coreutils 9.

## target
`-t DIR`, `-T`, `--parents`?
---
- `-t DIR`: target folder first, sources after (for `xargs cp -t dir`).
- `-T`: the target is a file name, never a folder to copy into.
- `--parents`: recreate each source's path under the target folder.

## trailing-dot (medium, react)
`cp -r src/ dst` vs `cp -r src/. dst` when dst exists?
---
`cp -r src dst` (with or without the slash) puts `src` inside an existing dst:
`dst/src/...`. `src/.` copies the contents of src into dst. (rsync is the one
where a trailing slash on the source matters.)

## sparse (hard)
What does `--sparse` do?
---
`--sparse=auto` (default) keeps holes when the source is sparse;
`--sparse=always` makes runs of zeros into holes; `never` writes every byte.
