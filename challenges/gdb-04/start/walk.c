#include <stdio.h>

int vals[] = {4, 8, 15, 16, 23, 42};
int *slots[9];

int deref(int *p) { return *p; }

int walk(int i) {
    if (i == 9)
        return 0;
    return deref(slots[i]) + walk(i + 1);
}

int main(void) {
    for (int i = 0; i < 9; i++)
        slots[i] = (i == 6) ? 0 : &vals[(i * 5) % 6];
    printf("%d\n", walk(0));
    return 0;
}
