#include <stdio.h>
#include <unistd.h>

int main(void) {
    #pragma omp parallel for
    for (int i = 0; i < 64; i++)
        usleep(i % 8 == 0 ? 20000 : 100);   /* some items are much slower */
    puts("done");
}
