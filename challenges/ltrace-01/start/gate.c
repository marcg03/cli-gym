#include <stdio.h>
#include <string.h>

int main(int argc, char **argv) {
    const char *k = "\x56\x57\x4e\x4b\x52\x16\x10";
    char pw[16];
    int i;
    for (i = 0; k[i]; i++)
        pw[i] = k[i] ^ 0x22;
    pw[i] = 0;
    if (argc > 1 && strcmp(argv[1], pw) == 0) {
        puts("welcome");
        return 0;
    }
    puts("denied");
    return 1;
}
