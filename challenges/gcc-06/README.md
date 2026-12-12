# Answer: Set a macro from the command line

```sh
gcc -DLEVEL=3 -o app app.c
```

- `-DNAME=value` is like `#define NAME value` at the top of every file. `-DNAME`
  alone sets it to 1. Builds use it to switch features on.

**Remember:** `-DNAME=value`.
