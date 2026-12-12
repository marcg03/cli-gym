#include <assert.h>
#include <stdio.h>

#define MAX_ENTRIES 8

int read_entries(int *entries) {
    int n = 0;
    for (int i = 0; i < 11; i++)
        entries[n++] = i * 7;
    return n;
}

void validate_entries(int n) { assert(n <= MAX_ENTRIES); }

int import_file(void) {
    int entries[16];
    int n = read_entries(entries);
    validate_entries(n);
    return n;
}

int main(void) {
    printf("%d\n", import_file());
    return 0;
}
