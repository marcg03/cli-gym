# Answer: Find where a login became the user

```sh
pstree -u -s -p $(pgrep -u alice -x sleep)     # user changes are shown as (alice)
ps -o pid,ppid,user,comm -p PID                # one step at a time
```

- Kernel: no syscall sets another process's credentials. PID 1 starts as root
  with every capability; each process can only change its own, and root
  (`CAP_SETUID`, `CAP_SETGID`) may switch to any uid.
- Userspace: `su` (like `login` or `sshd`) checks the password through PAM as
  root, forks, and the child calls `setgroups`, `setgid`, `setuid` on itself,
  then execs the shell, which execs `sleep`. So the first alice process is
  `su`'s child, and `su` itself stays root to close the PAM session.
- Here: `systemd` (root) → `su` (root) → `sleep` (alice).

**Remember:** a login drops to the user in its own process, then execs.
