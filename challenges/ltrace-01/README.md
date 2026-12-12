# Answer: Watch a program's library calls

```sh
ltrace -e strcmp ./gate guess 2>&1 | sed -n 's/.*strcmp("guess", "\([^"]*\)").*/\1/p' > out.txt
```

- ltrace shows calls into shared libraries with their arguments, like strace
  does for system calls. `-e NAME` limits it to some functions.

**Remember:** `ltrace -e func ./prog`.
