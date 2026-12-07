# Answer: Color only on a terminal

```sh
if [ -t 1 ]; then
    printf '\e[31mERROR\e[0m\n'
else
    echo ERROR
fi
```

- `[ -t 1 ]` is true when fd 1 (stdout) is a terminal (`isatty`). Escape codes
  in a file or another program's input are just garbage.
- Respect `NO_COLOR` too, and offer `--color=always` to force it.

**Remember:** `[ -t 1 ]` before printing colors.
