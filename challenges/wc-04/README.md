# Answer: Count characters, not bytes

```sh
wc -m < names.txt > out.txt
```

- In UTF-8, `é` is 2 bytes and 1 character: `-c` counts bytes, `-m`
  characters (by the locale: in the C locale both agree). Newlines count.

**Remember:** `wc -m` characters, `wc -c` bytes.
