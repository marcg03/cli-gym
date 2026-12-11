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
