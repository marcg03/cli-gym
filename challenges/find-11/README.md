# Answer: Delete what you find

```sh
find project -name '*.tmp' -delete
```

- `-delete` removes each path that matched the tests before it.
- Run the same command without `-delete` first, to see what would go.
- Order matters: `find project -delete -name '*.tmp'` deletes everything, since
  `-delete` comes before the test.

**Remember:** check with a dry run, then add `-delete` at the end.
