# Answer: Watch a program's library calls

```sh
ltrace -e strcmp ./gate guess
```

- ltrace shows calls into shared libraries with their arguments, like strace
  does for system calls. `-e NAME` limits it to some functions.

**Remember:** `ltrace -e func ./prog`.
