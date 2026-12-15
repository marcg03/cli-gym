#include <stdio.h>
#include <string.h>

struct field { char *key; char *value; };

size_t value_len(struct field *f) { return strlen(f->key) + strlen(f->value); }

int main(void) {
    struct field fs[3] = {{"host", "db1"}, {"port", "5432"}, {"user", NULL}};
    size_t n = 0;
    for (int i = 0; i < 3; i++)
        n += value_len(&fs[i]);
    printf("%zu\n", n);
    return 0;
}
