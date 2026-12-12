# Answer: Strip color codes from saved output

```sh
sed 's/\x1b\[[0-9;]*m//g' build.log > clean.log
```

- Colors are escape sequences: ESC `[` numbers `m`. `sed
  's/\x1b\[[0-9;]*m//g'` removes them. `less -R` shows them as colors, `cat -v`
  shows them as `^[[31m`.
- Most tools color only on a terminal (`--color=auto`), but some always do:
  `nix profile history` prints color codes into a pipe and ignores `NO_COLOR`.

**Remember:** Strip colors: `sed 's/\x1b\[[0-9;]*m//g'`.
