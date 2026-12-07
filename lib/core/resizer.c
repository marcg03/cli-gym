#include <stdio.h>

struct image { int width, height; };

int compute_scale(struct image *img, int target) { return img->width * 100 / (img->height * target / 1000); }

int main(void) {
    struct image photos[] = {{4000, 3000}, {1200, 2}};
    for (int i = 0; i < 2; i++)
        printf("%d\n", compute_scale(&photos[i], 400));
    return 0;
}
