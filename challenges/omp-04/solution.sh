sed -i 's|#pragma omp parallel for|#pragma omp parallel for reduction(+:sum)|' sum.c
