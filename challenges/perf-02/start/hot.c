#include <stdio.h>

double crunch(int n) {
    double s = 0;
    for (int i = 1; i < n; i++)
        for (int j = 1; j < 200; j++)
            s += (double)i / j;
    return s;
}

long tally(int n) {
    long t = 0;
    for (int i = 0; i < n; i++)
        t += i % 7;
    return t;
}

int main(void) {
    double s = 0;
    long t = 0;
    for (int k = 0; k < 40; k++) {
        s += crunch(20000);
        t += tally(200000);
    }
    printf("%.0f %ld\n", s, t);
    return 0;
}
