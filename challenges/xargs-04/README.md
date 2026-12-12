# Answer: Act on what find finds

```sh
find project -name '*.tmp' | xargs rm
```

- find prints the paths, the pipe feeds them to xargs, and xargs runs one
  `rm path path ...`.
- It works with any command that takes file names, which is why `find | xargs` is
  so common.

**Remember:** `find ... | xargs cmd` runs cmd on found files.
