# File permissions

## where
Where does the kernel keep a file's owner and permissions?
---
In its inode: `i_uid`, `i_gid` and `i_mode` (type plus the 12 permission
bits), loaded from the filesystem's on-disk inode. `stat` shows them.

## bare-uid (medium, react)
`ls -l` shows a number instead of an owner name. Why?
---
Files store only the uid. `ls` looks the name up in `/etc/passwd` (via NSS);
if the account was deleted, nothing maps the number back, so it prints it.

## dir-bits
On a folder, what do `r`, `w` and `x` allow?
---
`r` lists the names, `x` lets you pass through it (reach a file inside by
name), `w` with `x` creates, deletes and renames entries in it.

## open-time (medium, react)
You `chmod 000` a file that a process already has open. Can it still read?
---
Yes: permissions are checked when the file is opened. The open file
descriptor keeps the access it was granted until it is closed.

## path-x (medium, react)
A file is `644` but `cat` says Permission denied. What else is checked?
---
Every folder on the path needs `x` for you: the kernel checks search
permission on each one during lookup.

## class-order (medium, react)
A file is `0060`, owned by alice, group `devs`, and alice is in `devs`. Can
she read it?
---
No: the kernel picks one class and uses only its bits. Owner match (fsuid ==
file uid) means the owner bits decide, here none; group bits are never
consulted. Group bits are for non-owners in the group, other bits for the rest.

## chmod-symbolic
How do symbolic chmod modes work?
---
`[ugoa][+-=][rwxXst]`, comma-separated: `u+x`, `go-w`, `a=r`, `u=rwx,go=`.
`u` owner, `g` group, `o` others, `a` all (the default, filtered by umask).
`=` sets exactly; an empty right side (`go=`) clears.

## chmod-capital-x (medium)
What does capital `X` do in chmod?
---
Adds execute only for folders and for files that already have an execute bit
for someone. `chmod -R a+rX dir` makes a tree browsable without making data
files executable.

## chmod-options (medium)
`chmod -R`, `--reference`, `-v`, `-c`?
---
`-R` recursive; `--reference=F` copy F's mode; `-v` report every file, `-c`
only the ones changed. Symlinks are never changed themselves (their mode is
meaningless).

## chown-syntax
`chown user`, `user:group`, `user:`, `:group`?
---
- `chown ann f`: owner only.
- `chown ann:dev f`: owner and group.
- `chown ann: f`: owner, and group set to ann's login group.
- `chown :dev f`: group only (like `chgrp dev f`).

Only root (CAP_CHOWN) may give a file away; an owner may change its group to
one of their own groups.

## chown-options (medium)
`chown -R`, `-h`, `--from`, `--reference`?
---
`-R` recursive; `-h` change a symlink itself, not its target; `--from=ann`
change only files currently owned by ann; `--reference=F` copy F's owner and
group.

## chown-clears-suid (hard, react)
What happens to a setuid binary when you chown it?
---
The kernel clears the setuid and setgid bits on chown (as it does when a
non-root process writes the file), so a privilege doesn't move to the new
owner. Set the bits again after chown.
