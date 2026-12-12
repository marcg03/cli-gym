# Answer: List what a shared library exports

```sh
nm -D --defined-only libshop.so | awk '$2 == "T" {print $3}' | sort > out.txt
```

- `-D` reads the dynamic symbol table, what other programs can link to.
  `static` functions never appear there. `T` = code, `D`/`B` = data; `U` with
  `--undefined-only` is what the library needs.

**Remember:** `nm -D --defined-only`.
