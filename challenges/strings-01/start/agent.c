#include <stdio.h>
#include <string.h>

static const char *server = "https://update.example.net/v2/checkin";
static const char *ua = "orbit-agent/4.1";

int main(int argc, char **argv) {
    if (argc > 2 && strcmp(argv[1], "--debug") == 0)
        printf("%s %s\n", ua, server);
    puts("agent ok");
    return 0;
}
