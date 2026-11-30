# Answer: Build from several files

```sh
gcc -o calc main.c util.c
```

- gcc compiles each file and links them together. The header `util.h` is not
  passed: `#include` pulls it in.

**Remember:** list every `.c` file, not the `.h`.
