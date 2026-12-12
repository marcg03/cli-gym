# Answer: Search inside encrypted entries

```sh
pass grep 2222
```

It prints `servers/nas:` and the matching line.

- `pass grep` decrypts every entry and runs grep on it; grep options work
  (`pass grep -i`). `pass find` only matches entry names, which are not encrypted.

**Remember:** names: `pass find`; contents: `pass grep`.
