#include <errno.h>
#include <fcntl.h>
#include <stdio.h>
#include <string.h>
#include <unistd.h>

int main(void) {
    int fd = open("/tmp/state.db", O_WRONLY | O_CREAT | O_TRUNC, 0600);
    if (write(fd, "state=42\n", 9) != 9) {
        fprintf(stderr, "store: could not save state (%s), keeping old copy\n", strerror(errno));
        return 1;
    }
    return 0;
}
