# Answer: Build only one target

```sh
cmake --build build --target tool
```

- `-t` for short; several targets are allowed. Others: `clean`,
  `install`, `help` (`cmake --build build -t help` lists the targets).
  `-j 8` / `--parallel` sets the jobs, `-v` prints the commands.

**Remember:** `cmake --build build --target T`.
