# Answer: Give an nsjail an empty /tmp

```sh
nsjail -Mo -Q -c / -E PATH -T /tmp -- "$@"
```

- `-T DIR` (`--tmpfsmount`) mounts a tmpfs there.

**Remember:** `-T DIR`.
