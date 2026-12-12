#include <stdio.h>

int main(void) {
    long sum = 0;
    #pragma omp parallel for
    for (long i = 1; i <= 10000000; i++)
        sum += i;
    printf("%ld\n", sum);
}
