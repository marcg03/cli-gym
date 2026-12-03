#include <stdio.h>
#ifdef _OPENMP
#include <omp.h>
#endif

int main(void) {
    int threads = 1;
    #pragma omp parallel
    {
#ifdef _OPENMP
        #pragma omp single
        threads = omp_get_num_threads();
#endif
    }
    printf("%d\n", threads);
}
