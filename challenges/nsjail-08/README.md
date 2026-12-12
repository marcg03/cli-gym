# Answer: Fix an nsjail that finds no commands

```sh
nsjail -Mo -Q -c / -E PATH -- "$@"
```

- nsjail clears the environment: no `PATH`. `-E NAME` copies one variable
  from yours, `-E NAME=VALUE` sets one, `-e` keeps them all.
- The program itself must be a full path: nsjail calls `execv`, which doesn't
  search `PATH`.

**Remember:** nsjail empties the environment: `-E PATH`.
