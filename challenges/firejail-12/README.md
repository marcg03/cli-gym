# Answer: Keep a firejail home between runs

```sh
firejail --quiet --noprofile --private=/root/jail-home "$@"
```

- With a folder, `--private=DIR` mounts it as the home: what the program saves
  there survives, but it still sees nothing of the real home.

**Remember:** `--private=DIR`.
