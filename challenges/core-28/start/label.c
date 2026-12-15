#include <ctype.h>
#include <stdio.h>

void shout(char *s) {
    for (; *s; s++)
        *s = toupper((unsigned char)*s);
}

int main(void) {
    char *title = "quarterly report";
    shout(title);
    puts(title);
    return 0;
}
