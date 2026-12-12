# Answer: List the functions an object file defines

```sh
nm --defined-only lib.o | awk '$2 == "T" {print $3}' > out.txt
nm lib.o
```

- One line per symbol: address, type, name. `T` function in the code (text)
  section, `t` the same but local (`static`), `D`/`B` data, `U` undefined:
  needed from elsewhere. Uppercase means global.

**Remember:** `nm`: T function, U undefined, lowercase local.
