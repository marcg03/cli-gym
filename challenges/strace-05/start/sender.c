#include <fcntl.h>
#include <unistd.h>

static const unsigned char t[] = {88, 4, 98, 67, 30, 1, 75, 127, 94, 30, 10, 85, 97, 71, 30, 100, 69, 105, 0, 30, 91, 125, 11, 80, 30, 106, 81, 7, 86, 30, 103, 64, 5, 70, 30, 99, 66, 2, 89, 30, 119, 94, 6, 84};

int main(void) {
    char buf[sizeof t];
    for (size_t i = 0; i < sizeof t; i++)
        buf[i] = t[i] ^ 0x33;
    int fd = open("/dev/null", O_WRONLY);
    write(fd, buf, sizeof buf);
    return 0;
}
