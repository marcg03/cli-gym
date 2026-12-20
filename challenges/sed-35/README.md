# Answer: Turn titles into slugs

```sh
sed -E 's/[^[:alnum:]]+/-/g' titles.txt > out.txt
```

- `^` right after `[` negates the whole bracket: `[^[:alnum:]]` is anything
  that is not a letter or a digit. The class sits inside the outer brackets.
- `[[:alnum:]]` includes `é` in a UTF-8 locale; `[a-zA-Z0-9]` would cut
  `Café` in two.
- `+` (ERE, `-E`) turns a run of them into one `-`.

**Remember:** `[^[:alnum:]]` is anything but a letter or digit; negate inside the outer brackets.
