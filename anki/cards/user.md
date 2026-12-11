# Users and uids

## registered
Where is a uid registered?
---
Nowhere in the kernel. A uid is just a number a process sets: any process
with `CAP_SETUID` can `setuid()` to any 32-bit value. "Users" are lines in
`/etc/passwd` (or LDAP, systemd) that give numbers names.

## useradd-uid (medium)
How does `useradd` pick a uid?
---
The next free one from `UID_MIN` (usually 1000) to `UID_MAX` in
`/etc/login.defs`; system users (`-r`) use `SYS_UID_MIN`..`SYS_UID_MAX`.
It writes `/etc/passwd`, `/etc/shadow`, `/etc/group`. On NixOS,
`users.users` generates them at activation.

## login-flow (medium)
How does logging in give a process your uid?
---
A root process (login, sshd) checks the password through PAM, looks up
your uid, gid and groups through NSS, then calls `setgroups`, `setgid`,
`setuid` and execs your shell. Every child inherits that by `fork`.

## chown-unknown (medium, react)
Does `chown 4242 file` work when no user has uid 4242?
---
Yes: the kernel only stores the number. `ls -l` then shows `4242`.

## no-name (medium, react)
Your bash prompt reads `I have no name!`. Why?
---
The process runs with a uid that has no passwd entry, so bash can't look
up a name for `\u`. Everything else still works.

## shared-uid (hard)
Can two user names share one uid?
---
Yes: two `/etc/passwd` lines with the same number are the same user to
the kernel; tools show whichever name comes first (`useradd -o` allows it).

## uid-reuse (medium, react)
You delete a user and a new one gets the same uid. What happens to the old
user's files?
---
They now belong to the new user, since files store only the number. Find
them first: `find / -uid N` (or `-nouser` after deleting).

## useradd-writes (medium)
What does `useradd -m carol` actually do?
---
Edits text files in userspace: a line in `/etc/passwd` and `/etc/shadow`
(hash `!`, locked), a range in `/etc/subuid` and `/etc/subgid` if those exist,
and copies `/etc/skel` to the home, chowned to her, mode from `HOME_MODE` or
`UMASK`. The kernel is not told anything.

## private-group (medium)
Does `useradd carol` create a group `carol`?
---
Only with `USERGROUPS_ENAB yes` in `/etc/login.defs` (Debian, Fedora, Arch):
then a line in `/etc/group` and `/etc/gshadow`. NixOS leaves it unset, so she
gets `GROUP=100` (`users`) from `/etc/default/useradd` and no group is made.

## locked-new (easy, react)
Why can't a user made with `useradd` log in with any password?
---
`useradd` puts `!` in the shadow hash field, which no password matches. Set
one with `passwd NAME`; `passwd -S NAME` shows `L` while locked.

## home-string (medium, react)
`useradd carol` without `-m`: does `/home/carol` exist?
---
No: the home in `/etc/passwd` is only a string. Login warns and uses `/`.
`useradd -m` (or `CREATE_HOME yes`) creates and fills it from `/etc/skel`.

## nixos-mutable (hard, react)
On NixOS, a user added with `useradd` vanished after `nixos-rebuild switch`.
Why?
---
`users.mutableUsers = false`: activation regenerates `/etc/passwd`, `shadow`
and `group` with declared users only; the home stays, owned by a bare uid.
Even with `true`, `/etc/subuid` and `/etc/subgid` are rewritten from declared
users only. Declare it in `users.users`.
