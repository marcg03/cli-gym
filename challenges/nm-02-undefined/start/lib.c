#include <stdio.h>
#include <string.h>

int counter;
static int hidden;

int parse(const char *s) { return (int)strlen(s); }

void report(int n) { hidden += n; printf("%d\n", n + counter); }

static int helper(void) { return hidden; }

int total(void) { return helper(); }
