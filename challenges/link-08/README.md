# Answer: Fix a save that never reaches the disk

```sh
strace -e trace=openat,write ./game      # save.txt is opened, never written
nm -D lib/libsave.so | grep ' U '        # the library calls write
nm -D game | grep ' T '                  # and game offers one of its own
```

```c
static int show(int column, const char *text)    /* main.c: was  int write(...) */
```

- The loader looks a name up in the program first, then in the libraries. The
  game's own `write` came before libc's, so the library called it with
  `(fd, buffer, length)`: the score went to the screen, indented by the file
  descriptor's number, and the library believed all was well.
- No warning, even with `-Wall -Wextra`: `main.c` never includes `<unistd.h>`,
  so the compiler doesn't know the name is taken.
- `static` alone fixes it too: the name then never leaves `main.c`.
- `printf` kept working because libc calls its own `write` under an internal
  name that a program can't replace.
- It is `LD_PRELOAD`'s mechanism, by accident, and all in userspace: the
  kernel never got a write request for `save.txt`.

**Remember:** A non-`static` function named like a libc one replaces it for every library in the process.
