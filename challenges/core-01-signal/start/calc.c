#include <stdio.h>

int average(int *v, int n) {
    int sum = 0;
    for (int i = 0; i < n; i++)
        sum += v[i];
    return sum / n;
}

int main(void) {
    int scores[] = {72, 85, 91};
    int counted = 0;
    printf("%d\n", average(scores, counted));
    return 0;
}
