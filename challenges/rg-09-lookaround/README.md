# Answer: Match with a lookahead

```sh
rg -oP 'def \w+(?=\(user)' src
```

- `-P` switches to PCRE2: lookahead `(?=...)`, lookbehind `(?<=...)`, negative
  `(?!...)`, backreferences. The default engine is faster but has none of
  these.

**Remember:** `-P` for lookarounds and backreferences.
