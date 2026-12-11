# setpriv

## what
What is `setpriv`?
---
A util-linux tool that sets a process's privilege state (uids, gids, groups,
capabilities, securebits, no_new_privs, Landlock, SELinux/AppArmor labels) and
then execs a command. No PAM, no shell, no password.

## vs-su (medium)
`setpriv` versus `su` and `runuser`?
---
`su` and `runuser` go through PAM (limits, session, environment, login shell);
`setpriv` only changes the credentials you list. It's for scripts and
sandboxes, and runs as root to switch users.

## groups (medium)
Why does `setpriv --reuid=nobody --regid=nogroup cmd` refuse to run?
---
Changing the gid needs a choice for the supplementary groups: add
`--clear-groups`, `--keep-groups`, `--init-groups` (from `/etc/group`) or
`--groups=a,b`. With `--reuid` alone it runs, but keeps root's gid and groups.

## dump
What does `setpriv -d` show?
---
The current process's privilege state: uid/gid, groups, no_new_privs, the
capability sets (inheritable, ambient, bounding), securebits and labels.

## caps (medium)
Which `setpriv` options change capabilities?
---
`--inh-caps=`, `--ambient-caps=` and `--bounding-set=`, each a list like
`-all,+net_bind_service`. Ambient needs the capability inheritable first.

## securebits (hard)
What does `setpriv --securebits=+noroot` change?
---
uid 0 no longer gets capabilities on exec: root becomes an ordinary user who
owns root's files. `+noroot_locked` stops it being undone.

## pdeathsig (hard)
What does `setpriv --pdeathsig SIG` do?
---
Asks the kernel to send SIG to the command when its parent dies
(`PR_SET_PDEATHSIG`): `--pdeathsig KILL` ties a child's life to its parent.

## reset-env (medium)
What does `setpriv --reset-env` do?
---
Clears the environment (keeping `TERM`) and sets `HOME`, `SHELL`, `USER`,
`LOGNAME` for the target user and a default `PATH`.
