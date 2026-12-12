# Answer: Create a folder at every boot

```sh
echo 'd /run/app 0750 root root -' > /etc/tmpfiles.d/app.conf
systemd-tmpfiles --create
```

- Each line is `type path mode user group age`: `d` creates a folder, `f` a
  file, `L` a link; `age` lets `--clean` delete old files, as for /tmp.
- `/run` is emptied at every boot, so this is how folders there come back.

**Remember:** `/etc/tmpfiles.d/*.conf`, then `systemd-tmpfiles --create`.
