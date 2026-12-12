# Answer: Run a command only if the first failed

```sh
cat config.txt 2> /dev/null || echo 'no config' > out.txt
```

- `a || b` runs b only if a failed.
- A common pattern: `cd /some/dir || exit 1` in scripts.
- `a && b || c` looks like if/else, but c also runs when b fails.

**Remember:** `a || b` runs b after a failure.
