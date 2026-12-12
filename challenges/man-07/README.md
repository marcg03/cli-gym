# Answer: Show every page of a name

```sh
man -a intro
```

- `-a` shows every match one after another (quit each to get the next).
  Without it, man shows only the first.
- man-db's order is `1 n l 8 3 0 2 5 4 9 6 7`: commands before admin commands,
  before library functions and system calls.

**Remember:** `man -a NAME`.
