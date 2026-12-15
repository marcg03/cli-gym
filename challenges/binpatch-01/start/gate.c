#include <stdio.h>
#include <string.h>

int check_license(const char *key) {
    return strcmp(key, "XK-2291-QF") == 0;
}

int main(int argc, char **argv) {
    const char *key = argc > 1 ? argv[1] : "";
    if (check_license(key)) {
        puts("granted");
        return 0;
    }
    puts("denied");
    return 1;
}
