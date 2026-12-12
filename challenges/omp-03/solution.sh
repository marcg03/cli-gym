sed -i 's|^    for (int i = 0; i < N; i++)|    #pragma omp parallel for\n&|' roots.c
