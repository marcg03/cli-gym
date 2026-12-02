# Answer: List the sections

```sh
readelf -SW add.o | sed -n 's/^ *\[ *[0-9]*\] \([^ ]*\).*/\1/p' | grep -v '^NULL$' > out.txt
readelf -S -W add.o
```

- `-S` lists sections: `.text` code, `.data` initialized data, `.bss` zeroed
  data, `.rodata` constants, `.symtab` symbols. `-W` keeps each on one line.

**Remember:** `readelf -S`.
