# Answer: Show the locale settings

```sh
locale > out.txt
```

- `locale` prints `LANG`, each `LC_*` category with the value it ends up with
  (in quotes when it comes from `LANG` or `LC_ALL`), and `LC_ALL`.
- `LC_CTYPE` decides the encoding: UTF-8 or not.

**Remember:** `locale` shows the effective locale.
