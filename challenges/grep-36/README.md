# Answer: Find names that start with a capital

```sh
grep '^[[:upper:]]' guests.txt > out.txt
```

- `[[:upper:]]` is any capital letter the locale knows, so `Émile` and
  `Ørjan` count. `[A-Z]` is only the 26 ASCII letters.
- The gym runs in `C.UTF-8`, where classes cover all of Unicode but ranges
  follow code point order: `É` (U+00C9) is far past `Z`.

**Remember:** `[[:upper:]]` is every capital letter; `[A-Z]` only the ASCII ones.
