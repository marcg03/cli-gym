# exec

## execve
What does `execve()` do?
---
Replaces the program running in the process with a new one. The PID stays the
same; on success it never returns. POSIX.

## keeps (medium)
What survives an `execve()`?
---
Kept: PID, parent, open fds (except close-on-exec ones), working folder, uids,
ignored signals, limits. Lost: memory, signal handlers (reset to default),
threads.

## family (medium)
How do `execl`, `execv`, `execlp`, `execvp` and `execve` differ?
---
- `l`: arguments as a list; `v`: as an array.
- `p`: searches `PATH`.
- `e`: takes the environment explicitly.

All end in the `execve` system call.

## no-shebang (medium, react)
An executable script has no `#!` line. `./job` works at your prompt, but
`strace ./job` says `Exec format error`. Why?
---
The kernel refuses the file in both cases (`ENOEXEC`): it is neither an ELF
binary nor a `#!` script. At the prompt your shell, in userspace, then runs it
as a shell script itself. strace has no such fallback. Start the script with
`#!/bin/sh`.

## no-shebang-who (medium)
Which programs can start an executable script that has no `#!` line?
---
- **Yes**: shells, and programs that use glibc's `execvp`, which retries with
  `/bin/sh`: `env`, `xargs`, `find -exec`, `timeout`, `nohup`, `nice`.
- **No**: strace, Python's `subprocess`, systemd's `ExecStart=`
  (`status=203/EXEC`). They report `Exec format error`.

The fallback is all userspace: the kernel always refuses.

## denied-or-format (medium, react)
`Permission denied`, `Exec format error`, or `No such file or directory` for a
script that is there: what does each point to?
---
- **EACCES**: no execute permission (`chmod +x`), or a `noexec` mount.
- **ENOEXEC**: no `#!` line, or a binary for another CPU.
- **ENOENT**: the interpreter in its `#!` line doesn't exist, such as
  `/bin/bash` on NixOS. bash says `bad interpreter`.

## setuid
What does the setuid bit do at exec?
---
The process gets the file owner's user ID as its effective uid; the real uid
stays the caller's. Linux ignores it on scripts, on `nosuid` mounts and with
`no_new_privs`.

## real-effective (medium)
What are the real, effective and saved user IDs?
---
- **Real**: who started the process.
- **Effective**: what permission checks use.
- **Saved**: lets a setuid program drop privileges and take them back.

## suid-program
What is a setuid program, and why do they exist?
---
An executable with the setuid bit, so it runs with its owner's rights (usually
root) whoever starts it. It lets normal users do one privileged job the
program controls: `passwd` writes `/etc/shadow`, `su` and `sudo` switch users.

## suid-ls
How do you set the setuid bit, and how does `ls -l` show it?
---
`chmod u+s FILE` or `chmod 4755 FILE` (the leading 4). `ls -l` shows `s` in
the owner's execute slot: `-rwsr-xr-x`. A capital `S` (`-rwSr--r--`) means
setuid without execute: it does nothing.

## sgid-file (medium)
What does the setgid bit do on an executable?
---
The same as setuid for the group: at exec the effective gid becomes the
file's group, the real gid stays yours. `chmod g+s` or `2755`, shown as `s` in
the group slot (`-rwxr-sr-x`). Used for programs that need one group, such as
`utempter` (group `utmp`).

## find-suid (medium)
How do you list the setuid and setgid files on a system?
---
`find / -xdev -perm /6000 -type f` (`-perm -4000` for setuid only). Each is
a way to gain privilege, so the list is kept short and audited.

## suid-script (medium, react)
You `chmod u+s` a root-owned shell script. Does it run as root?
---
No: Linux ignores setuid and setgid on `#!` scripts. The kernel would exec the
interpreter by path, and someone could swap the script in between (a race).
Use a compiled wrapper, sudo, or a service.

## suid-ptrace (hard, react)
You run a setuid-root program under `strace` or `gdb` as a normal user. What
uid does it get?
---
Your own: the kernel doesn't grant the setuid bit (or file capabilities) to a
traced process unless the tracer has `CAP_SYS_PTRACE`. Otherwise you could
rewrite a root process's memory.

## suid-nixos (medium)
Where are setuid programs on NixOS?
---
In `/run/wrappers/bin` (first in `PATH`): small wrappers made at boot from
`security.wrappers`, which exec the real program from the store. The store
itself holds no setuid files: Nix clears those bits, and any user could
build one.

## suid-alternatives (medium)
What replaces setuid programs today?
---
File capabilities (`setcap cap_net_raw+ep ping`): only the one privilege, not
all of root. And privileged services asked over D-Bus, with polkit deciding
(`systemctl`, `run0`, udisks): the privileged code never runs in your
process.
