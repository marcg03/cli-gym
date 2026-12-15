#include <unistd.h>

void jobs_run(void);
void jobs_archive(void);

int main(void) {
    jobs_run();
    sleep(600);
    jobs_archive();
    return 0;
}
