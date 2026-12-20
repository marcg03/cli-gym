# Answer: Find words that start lowercase

```sh
grep '^[[:lower:]]' words.txt > out.txt
```

- A range like `[a-z]` follows the locale's order of characters. In
  `C.UTF-8` that is code point order, so `é`, `ø` and `ü` fall outside it.
- `[[:lower:]]` asks the locale which characters are lowercase, so it finds
  them all. With `LC_ALL=C`, classes shrink back to ASCII.

**Remember:** ranges follow the locale's order; `[[:lower:]]` means lowercase everywhere.
