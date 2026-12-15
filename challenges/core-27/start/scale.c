#include <stdio.h>

int per_item(int total, int items) { return total / items; }

int main(void) {
    int totals[4] = {120, 80, 45, 9};
    int counts[4] = {4, 2, 0, 3};
    for (int i = 0; i < 4; i++)
        printf("%d\n", per_item(totals[i], counts[i]));
    return 0;
}
