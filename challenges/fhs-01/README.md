# Answer: Find what lives in RAM

```sh
findmnt -rn -t tmpfs -o TARGET > out.txt
findmnt -t tmpfs
df -h -t tmpfs
```

- Gone at every reboot: `/run` (sockets, PIDs, runtime state), `/dev/shm`,
  `/run/user/UID`, often `/tmp`. Here `/` too, like an impermanent root.
- What survives belongs in `/etc` (config), `/var/lib` (state), `/var/log`,
  `/var/cache` (can be rebuilt), `/home`. `/usr` is for installed software,
  read-only in principle.

**Remember:** `findmnt -t tmpfs`.
