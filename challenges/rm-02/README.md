# Answer: Delete a file whose name starts with a dash

```sh
rm -- -rf      # or: rm ./-rf
```

- A name starting with `-` reads as options. `--` ends the options: everything
  after it is a name. `./-rf` works too, as it no longer starts with `-`.

**Remember:** `--` ends options.
