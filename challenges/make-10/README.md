# Answer: Keep building after a failure

```sh
make -k all
```

- `-k` (keep going) builds every target that doesn't depend on the failed one.
  Useful to see all the errors at once.

**Remember:** `make -k`.
