# Answer: Search for a literal string

```sh
rg -F 'price[0]*2' calc.py > out.txt
```

- `-F` treats the pattern as plain text: no escaping `[`, `*`, `.`. Same flag
  in grep. As a regex, `price[0]*2` means "price, any number of 0s, 2".

**Remember:** `rg -F` / `grep -F` literal.
