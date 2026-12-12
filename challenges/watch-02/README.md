# Answer: Wait until something changes

```sh
watch -g -n 1 ls
```

- `-g` (`--chgexit`) exits when the output changes; `-e` exits on a non-zero
  status. Handy as a blocking "wait until" step.

**Remember:** `watch -g` exits on change.
