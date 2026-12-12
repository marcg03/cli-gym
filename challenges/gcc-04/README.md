# Answer: Point gcc at a header folder

```sh
gcc -I include -o calc src/main.c src/util.c
```

- `-I dir` adds a folder to search for `#include "..."` and `<...>` headers.

**Remember:** `-I dir` for headers.
