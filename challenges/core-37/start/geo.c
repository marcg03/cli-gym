#include <math.h>

struct point { double x, y; };

double geo_dist(const struct point *a, const struct point *b) {
    double dx = a->x - b->x, dy = a->y - b->y;
    return sqrt(dx * dx + dy * dy);
}
