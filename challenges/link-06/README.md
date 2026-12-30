# Answer: Catch a missing symbol before the program runs

```sh
gcc -Wall -Wextra -g -shared -fPIC -Wl,-z,defs -o game.so game.c
# undefined reference to `game_time'
```

- A program must have every symbol resolved at link time. A shared library may
  leave some open, in case the program that loads it provides them, so by
  default the linker says nothing and the loader finds out at run time.
- `-z defs` (same as `--no-undefined`) applies the program's rule to a library.
  You then have to list every library it uses, such as `-lm`.
- It checks that *someone* defines the name, not that it is the thing you meant:
  a missing `time` would still pass, because libc has one.
- `-Wl,` passes an option through gcc to the linker, commas becoming spaces.

**Remember:** `-Wl,-z,defs` when linking a `.so`: missing symbols fail the build, not the run.
