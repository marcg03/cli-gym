#include <fcntl.h>
#include <stdio.h>
#include <sys/stat.h>
#include <unistd.h>

int main(void) {
    const char *names[] = {"/tmp/q/a.log", "/tmp/q/b.log", "/tmp/q/c.log", "/tmp/q/d.log"};
    int fd[4];
    mkdir("/tmp/q", 0700);
    for (int i = 0; i < 4; i++)
        fd[i] = open(names[i], O_WRONLY | O_CREAT, 0600);
    close(fd[1]);
    int again = open(names[3], O_WRONLY | O_APPEND);
    for (int i = 0; i < 4; i++)
        if (i != 1) write(fd[i], "ok\n", 3);
    write(again == fd[1] ? fd[2] : again, "ALERT\n", 6);
    for (int i = 0; i < 4; i++)
        unlink(names[i]);
    return 0;
}
