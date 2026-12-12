# Answer: Read a string from memory

```sh
gdb -q -batch -ex 'break decode' -ex run -ex finish -ex 'x/s buf' ./vault 2>/dev/null | sed -n 's/.*<buf>:[[:space:]]*"\(.*\)"$/\1/p' > out.txt
```

- `x/FMT ADDR` examines memory: `x/s` a string, `x/8xb` 8 hex bytes, `x/4dw` 4
  ints, `x/3i $pc` instructions. `printf "%s\n", buf` and `print buf` work too.

**Remember:** `x/s`, `x/8xb`, `x/i`.
