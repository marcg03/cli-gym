# Answer: Run a command on each result

```sh
fd -e py -x cp {} {}.bak
```

- `-x CMD` runs the command once per result, in parallel; `-X` once with all of
  them. `{}` is the path, `{.}` without extension, `{/}` the base name.

**Remember:** `fd -x cmd {}`, `-X` for all at once.
