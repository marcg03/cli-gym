# Answer: Fix a PID list ps calls improper

```sh
ps -o etimes= -p "$(tr -d ' ' < app.pid)" | tr -d ' ' > out.txt
```

- ps right-aligns numbers, so `ps -o pid=` writes `   4343` with leading
  blanks. List options (`-p`, `--ppid`, `-s`, `-C`...) refuse a list that
  starts or ends with a blank: `improper list`.
- Strip the blanks (`tr -d ' '`), or leave `$(cat app.pid)` unquoted so the
  shell's word splitting drops them. `pgrep` prints bare PIDs.

**Remember:** ps output is padded; `tr -d ' '` before reusing it.
