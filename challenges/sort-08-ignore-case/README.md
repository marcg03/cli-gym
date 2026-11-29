# Answer: Sort ignoring case

```sh
LC_ALL=C sort -f names.txt > out.txt
```

- In the C locale, sort compares bytes: every capital comes before every small
  letter, so `Zoe` lands before `adam`.
- `-f` (fold case) compares as if everything were in capitals.
- `LC_ALL=C` before a command sets that variable for this one command only.

**Remember:** `sort -f` ignores case.
