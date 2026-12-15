#include <stdio.h>

struct point { double x, y; };
double geo_dist(const struct point *a, const struct point *b);

double route_length(const struct point **stops, int n) {
    double len = 0;
    for (int i = 1; i < n; i++)
        len += geo_dist(stops[i - 1], stops[i]);
    return len;
}

int main(void) {
    struct point a = {0, 0}, b = {3, 4}, d = {6, 8};
    const struct point *stops[4] = {&a, &b, NULL, &d};
    printf("%.1f\n", route_length(stops, 4));
    return 0;
}
