# Answer: Fix a link that misses a symbol

```sh
gcc -o app main.c -L. -lgeo      # not: gcc -o app -L. -lgeo main.c
```

- The linker reads arguments left to right and takes from a static library
  only what is needed *so far*. A library listed before the code that uses it
  contributes nothing. Libraries go last, after the objects that need them.

**Remember:** libraries after the files that use them.
