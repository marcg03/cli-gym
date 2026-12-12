# Answer: Run a command as a user with their groups

```sh
setpriv --reuid=alice --regid=users --init-groups "$@"
```

- `--init-groups` sets the groups from `/etc/group` (`initgroups(3)`), like a
  login. `--groups=video,audio` lists them by hand.

**Remember:** `--init-groups`.
