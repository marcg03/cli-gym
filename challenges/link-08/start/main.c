#include <stdio.h>
#include "save.h"

/* Writes text on the screen, some columns in. */
int write(int column, const char *text) {
    return printf("%*s%s\n", column, "", text);
}

int main(void) {
    write(4, "game over");
    if (save_score(42) == 0)
        write(4, "saved");
    return 0;
}
