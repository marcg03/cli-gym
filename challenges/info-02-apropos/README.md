# Answer: Search the indexes of every manual

```sh
info -k TZ
```

- `-k` (`--apropos`) searches the indexes of all manuals and prints
  `"(manual)node" -- entry`.
- Inside info, `i` searches the current manual's index and `,` goes to the
  next match.

**Remember:** `info -k WORD`.
