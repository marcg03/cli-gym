#include <time.h>

time_t time(time_t *t) {
    if (t)
        *t = 946684800;
    return 946684800;
}
