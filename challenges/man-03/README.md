# Answer: Search page descriptions

```sh
man -k -s 2 'file descriptor'
```

- `man -k` is `apropos`: it searches page names and descriptions (the NAME
  line), not the page text. The keyword is a regular expression, any case.
- `-s 2` keeps one section; it also works for `man -f`.

**Remember:** `man -k WORD` (apropos), `-s N` for one section.
