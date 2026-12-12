# Answer: Run a program in another root folder

```sh
chroot /srv/jail /bin/sleep 1000 &
readlink /proc/$!/root        # /srv/jail
```

- `chroot DIR CMD` changes the root folder, then runs CMD, looked up inside DIR.
  It needs `CAP_SYS_CHROOT` and is no security boundary for root: a root process
  can chroot again and climb out. Containers use `pivot_root` in a mount
  namespace instead.

**Remember:** `chroot DIR cmd` (the command is looked up in DIR).
