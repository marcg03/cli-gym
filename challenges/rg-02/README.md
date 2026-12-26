# Answer: Search hidden and ignored files too

```sh
rg -n -uu TODO project > out.txt
rg -uu TODO project       # -u: ignored files too, -uu: hidden too, -uuu: binary too
```

- `--hidden` and `--no-ignore` are the long forms. When rg finds nothing you
  expected, check `.ignore`/`.gitignore` and hidden files first.

**Remember:** `-u` ignored, `-uu` + hidden, `-uuu` + binary.
