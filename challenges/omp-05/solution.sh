sed -i 's|#pragma omp parallel for|#pragma omp parallel for schedule(dynamic, 4)|' jobs.c
