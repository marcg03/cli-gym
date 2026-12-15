# Answer: Wrap a library function and still call the real one

```sh
cat > spy.c <<'EOF'
#define _GNU_SOURCE
#include <dlfcn.h>
#include <stdio.h>

FILE *fopen(const char *path, const char *mode) {
    static FILE *(*real)(const char *, const char *);
    if (!real)
        real = dlsym(RTLD_NEXT, "fopen");
    fprintf(stderr, "open: %s\n", path);
    return real(path, mode);
}
EOF
gcc -shared -fPIC -o spy.so spy.c
LD_PRELOAD=./spy.so ./cfgload
```

- The loader (`ld.so`, userspace) resolves each symbol by searching loaded
  objects in order: the program, then `LD_PRELOAD` libraries, then its
  `DT_NEEDED` libraries. So your `fopen` wins over libc's.
- `dlsym(RTLD_NEXT, "fopen")` finds the next definition after yours in that
  order: libc's. `_GNU_SOURCE` makes `RTLD_NEXT` visible.
- Calling `fprintf` inside is fine here; wrapping `malloc` this way recurses
  (dlsym itself allocates), which needs more care.

**Remember:** Same-named function in the preload + `dlsym(RTLD_NEXT, "fopen")` for the real one.
