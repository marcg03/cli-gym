#include <stdio.h>

struct reading { long when; int celsius; };

int warmest(struct reading **rs, int n) {
    int best = -273;
    for (int i = 0; i < n; i++)
        if (rs[i]->celsius > best)
            best = rs[i]->celsius;
    return best;
}

int main(void) {
    struct reading a = {1, 12}, b = {2, 17}, d = {4, 9};
    struct reading *rs[4] = {&a, &b, NULL, &d};
    printf("%d\n", warmest(rs, 4));
    return 0;
}
