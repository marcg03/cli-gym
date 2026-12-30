#include <fcntl.h>
#include <stdio.h>
#include <unistd.h>
#include "save.h"

int save_score(int score) {
    char line[32];
    int len = snprintf(line, sizeof line, "score %d\n", score);
    int fd = open("save.txt", O_WRONLY | O_CREAT | O_TRUNC, 0644);
    if (fd < 0)
        return -1;
    int failed = write(fd, line, len) < 0;
    close(fd);
    return failed ? -1 : 0;
}
