#include <math.h>
#include <stdio.h>
#include <stdlib.h>

int main(int argc, char **argv) {
    double x = argc > 1 ? atof(argv[1]) : 1764;
    printf("%.0f\n", sqrt(x));
    return 0;
}
