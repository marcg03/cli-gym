# Answer: List what is bind-mounted

```sh
findmnt                         # SOURCE column: /dev/vda[/srv] = folder /srv of vda
findmnt -o TARGET,SOURCE,FSROOT
```

- A bind mount shows one folder at another place. `findmnt` shows it as the device
  with the folder in brackets: `/dev/vda[/var/log/app]`.
- That's how impermanence works: `/` is a tmpfs or a volume wiped at boot, and
  every path that must survive is bound from `/persist`. Anything not listed is
  gone at the next boot.

**Remember:** `findmnt`: `dev[/path]` is a bind mount.
