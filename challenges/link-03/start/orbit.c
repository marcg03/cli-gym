#include <math.h>
#include <stdio.h>

int main(void) {
    volatile double x = 3, y = 4;
    printf("%.2f\n", sqrt(x * x + y * y));
    return 0;
}
