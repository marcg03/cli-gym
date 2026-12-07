# Answer: Count bytes in the C locale

```sh
LC_ALL=C wc -m < name.txt > out.txt
```

- `LC_ALL` overrides `LANG` and every `LC_*` variable; set before a command,
  only that command sees it.
- In a UTF-8 locale `wc -m` counts `ë` and `東` as one character each; in `C`
  it counts their bytes (2 and 3). The same goes for `cut`, `tr`, `awk`
  `length` and regex `.`.

**Remember:** `LC_ALL=C cmd` for byte semantics.
