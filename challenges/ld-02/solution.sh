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
