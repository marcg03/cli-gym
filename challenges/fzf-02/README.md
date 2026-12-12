# Answer: Match exact words

```sh
fzf --filter "'test_ .py$" < files.txt > out.txt
```

- Query syntax: `'word` exact, `^start`, `end$`, `!not`, space for AND, `|` for
  OR. `-e` makes every term exact.

**Remember:** fzf query: `'exact`, `^`, `$`, `!`, `|`.
