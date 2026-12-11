# Answer: Keep the shell away from find's pattern

```sh
find etc -name '*.conf' > out.txt
```

- Unquoted, `*.conf` is a shell glob: it expands to `local.conf` in the current
  folder before find runs, so find looks for files named exactly `local.conf`.
  Quote patterns meant for the tool: find `-name`, grep, `rsync --exclude`, `git
  ls-files`, `fd -g`.
- `-name` matches the base name only, like a shell glob; `-path` matches the
  whole path, and there `*` also crosses `/`.

**Remember:** Quote find's `-name '*.x'`, or the shell expands it first.
