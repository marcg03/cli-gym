#include <stdio.h>
#include <string.h>

char buf[32];
static const unsigned char k[] = {53, 40, 57, 50, 51, 62, 119, 54, 59, 52, 46, 63, 40, 52, 119, 110, 104};

void decode(void) {
    for (size_t i = 0; i < sizeof k; i++)
        buf[i] = k[i] ^ 0x5a;
}

int main(void) {
    decode();
    memset(buf, 0, sizeof buf);
    puts("done");
    return 0;
}
