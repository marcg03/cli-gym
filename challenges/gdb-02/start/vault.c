#include <stdio.h>

int check(int code) {
    return code == 0;
}

int main(void) {
    int pin = 7;
    for (int i = 1; i < 9; i++)
        pin = (pin * 31 + i) % 10000;
    printf("%s\n", check(pin) ? "open" : "locked");
    return 0;
}
