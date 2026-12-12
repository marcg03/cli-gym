# Answer: Print make's commands without running them

```sh
make -n > out.txt
```

- `make -n` (`--dry-run`, `--just-print`) prints every recipe line that would run.
  Lines marked `+` or calling `$(MAKE)` still run.
- rsync and git also use `-n`; most other tools spell it `--dry-run`.

**Remember:** `make -n` prints the commands without running them.
