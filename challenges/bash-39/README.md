# Answer: Quote a string for reuse in a command

```sh
printf '%q\n' "$(cat name.txt)" > out.txt
```

- `%q` escapes a value so the shell reads it back as the same single word:
  for building commands to print, log, or send over `ssh`. `${v@Q}` does the
  same in bash 4.4+.

**Remember:** `printf %q`, `${v@Q}`.
