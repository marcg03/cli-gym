#include <math.h>
#include <stdio.h>

#define N 4000000
static double out[N];

int main(void) {
    for (int i = 0; i < N; i++)
        out[i] = sqrt((double)i);
    printf("%.0f\n", out[N - 1]);
}
