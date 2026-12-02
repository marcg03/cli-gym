# Answer: List the sections

```sh
readelf -S -W add.o
```

- `-S` lists sections: `.text` code, `.data` initialized data, `.bss` zeroed
  data, `.rodata` constants, `.symtab` symbols. `-W` keeps each on one line.

**Remember:** `readelf -S`.
