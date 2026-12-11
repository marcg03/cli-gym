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

## group-storage (medium)
How does the kernel store a process's groups?
---
In `struct cred`: the gids (real, effective, saved, fs) as fields, and the
supplementary groups as a `group_info`, a sorted array of gids. `setgroups()`
sorts it once, so lookups are a binary search.

## group-match (hard)
How does the kernel decide that a file's group matches you?
---
`in_group_p(gid)`: true if it equals your filesystem gid, else a binary
search of your supplementary list (`groups_search`). The primary gid is not
special beyond being the fsgid; `/etc/group` is never read.

## who-sets (medium)
Who fills in a login shell's credentials?
---
Its own process, before exec. PID 1 starts with `init_cred` (root, every
capability). `login`, `sshd` or `su` check the password through PAM as root,
then call `setgroups`, `setgid`, `setuid` on themselves (or a forked child)
and `execve` the shell, which keeps the credentials. No syscall sets another
process's uid.

## only-way-up (medium)
How can a process with a normal uid ever become root?
---
Only by `execve` of a setuid-root file (sudo, su, passwd): the kernel sets the
effective uid to the file's owner. `no_new_privs` and `nosuid` mounts make it
ignore the bit, so sudo then says "effective uid is not 0".

## seteuid-back (hard, react)
Root calls `seteuid(1000)`, then runs untrusted code. Is that safe?
---
No: the saved uid is still 0, so the code can `seteuid(0)` back. To drop for
good call, as root, `setgroups`, `setgid`, then `setuid` (sets real,
effective and saved). gid first: afterwards you can't change it.

## new-group-running (medium, react)
You `usermod -aG devs alice`. Why does her open shell still lack `devs`?
---
Groups are copied into a process's credentials at login (`initgroups` reads
`/etc/group`, then `setgroups`) and inherited. Editing the file changes no
running process: log in again, or `newgrp devs` / `sg devs CMD`. `id` shows
the process's groups; `id alice` reads `/etc/group`.
