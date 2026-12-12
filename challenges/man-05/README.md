# Answer: Search the text of every page

```sh
man -wK -s 5 RandomizedDelaySec
```

- `-K` searches the full text of every page, slowly. Alone it opens each match
  and asks; with `-w` it prints the file of each match.
- apropos only searches the NAME line, so it can't find an option.

**Remember:** `man -wK WORD`.
