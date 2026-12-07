#include <fcntl.h>
#include <stdio.h>
#include <sys/mman.h>
#include <unistd.h>

int main(void) {
    char path[32];
    snprintf(path, sizeof path, "tables/zone-%c.dat", 'a' + (int)(getpid() > 0) * 2);
    int fd = open(path, O_RDONLY);
    char *table = mmap(NULL, 8192, PROT_READ, MAP_PRIVATE, fd, 0);
    close(fd);
    table[100] = 0;
    return 0;
}
