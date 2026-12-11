# Credentials

## uid-0
What makes root special?
---
Effective user ID 0 skips most permission checks (on Linux, because it holds all
capabilities). The name `root` is only a label in `/etc/passwd`.

## groups
What groups does a process have?
---
A real and an effective group ID, plus a list of supplementary groups, taken from
`/etc/group` at login. Group changes take effect at the next login (or `newgrp`).

## setuid-call (medium)
`setuid()` vs `seteuid()`?
---
`seteuid()` changes only the effective uid, and a setuid program can switch back
through the saved uid. `setuid()` as root sets real, effective and saved at once:
there's no way back.

## fsuid (hard)
What is the filesystem uid?
---
A Linux-only uid used for file permission checks, normally equal to the
effective uid. NFS servers used it to act as a user on files only.

## umask
What is the umask?
---
Bits taken away from the permissions of new files: with umask 022, a file asked
for as 666 is created 644. Inherited by children; `umask` shows it.

## sticky-setgid-dir (medium)
What do the sticky bit and setgid do on a folder?
---
Sticky (`/tmp`, `t`): only a file's owner may delete or rename it. Setgid (`s` on
the group): new files take the folder's group, for shared project folders.

## no-users (medium)
Does the kernel know about users?
---
No user objects or names: only numbers. Each process has a `struct cred`
with uids and gids, supplementary groups and capabilities. Names live in
userspace (`/etc/passwd`, LDAP...) and are looked up through NSS.

## cred-fields (medium)
What does a process's `struct cred` hold?
---
Real, effective, saved and filesystem uids (and the same four gids), the
supplementary groups, the capability sets, the user namespace, and LSM
labels. `/proc/PID/status` shows `Uid:`, `Gid:`, `Groups:`, `Cap*:`.

## per-user (hard)
What does the kernel track per uid, if users aren't objects?
---
Counters per uid (and user namespace): processes, inotify watches, message
queues, locked memory. `RLIMIT_NPROC` is checked against the count of all
processes of that real uid, across every login and session.
