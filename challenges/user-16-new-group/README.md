# Answer: Give a running service a new group

```sh
id alice                                       # lists devs: read from /etc/group
grep Groups /proc/$(systemctl show -p MainPID --value sync)/status   # no devs
systemctl restart sync
```

- Kernel: a process's groups are a list in its credentials (`struct cred`),
  set once by `setgroups()` when the session or service starts and inherited
  by its children. The kernel checks that list, never `/etc/group`.
- Userspace: `usermod -aG` only edits `/etc/group`. `id alice` reads that file;
  plain `id` shows the groups your own process really has.
- So only new processes get it: restart the service, or log in again for a
  shell (`newgrp devs` or `sg devs CMD` for a quick switch).

**Remember:** new group = new process: restart or re-login.
