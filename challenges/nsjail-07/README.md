# Answer: Run an nsjail as another uid

```sh
nsjail -Mo -Q -c / -E PATH -u 99999 -g 99999 -- "$@"
```

- `-u` and `-g` set the ids inside its user namespace (default: yours).
  `-U IN:OUT:COUNT` maps ranges, which needs `newuidmap`.

**Remember:** `-u UID -g GID`.
