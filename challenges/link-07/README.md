# Answer: Fix a game that crashes on its first frame

```sh
nm -D game.so | grep -w time                         # U time@GLIBC_2.2.5
LD_DEBUG=bindings ./play 2>&1 | grep "symbol \`time'"  # ... to .../libc.so.6
echo libc.so.6 > out.txt
```

```c
static float game_time;      /* game.c: your own name, and really defined */
```

- `extern float time;` only promises that a `time` exists somewhere. Nobody
  here defined one, but libc has a function `time()`, and the linker matches
  names, never types. Even `-z defs` is satisfied.
- So the "float" is the function's machine code. Reading it gives garbage;
  writing to it crashes, because code pages are not writable. (On x86-64 libc
  hands out the vDSO's `time`, code the kernel maps into every process, so gdb
  shows the address in a "system-supplied DSO".)
- The same line in a plain program, not a `.so`, usually fails to link: PIE code
  reaches its variables in a way that can't point into another library's code.
- Dropping `extern` but keeping the name still crashes: the loader looks in the
  program and its libraries first and finds libc's `time` before yours. `static`
  or `-Wl,-Bsymbolic` avoids that, a name of your own avoids all of it.
- With `#include <time.h>` in the file, gcc refuses: `'time' redeclared as
  different kind of symbol`.
- Userspace picks the wrong `time` (linker, then loader). The kernel only
  refuses the write and sends SIGSEGV.

**Remember:** `extern` plus a name libc owns links silently: `nm -D` shows `U name@GLIBC`.
