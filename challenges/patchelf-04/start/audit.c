#include <stdio.h>

__attribute__((constructor)) static void hello(void) { fprintf(stderr, "audit: started\n"); }
