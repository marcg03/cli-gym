# Answer: List known terminal types

```sh
toe -a > out.txt
```

- `toe` (table of entries) lists the entries of the terminfo database: name,
  tab, description. `-a` covers every folder ncurses searches, not only the
  first.
- `toe -a | grep -i foot` to check whether a type is installed.

**Remember:** `toe -a` lists terminal types.
