# Answer: Read a program's section sizes

```sh
size app          # text data bss dec hex filename
```

- `text` code and constants, `data` initialized globals, `bss` zeroed globals,
  which take no space in the file, only in memory. `size -A` per section.

**Remember:** `size prog`: text, data, bss.
