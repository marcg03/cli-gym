#include "tinyfx.h"

static struct { float y, speed; } particles[TFX_MAX_PARTICLES];
static int alive;

int tfx_emit(int n) {
    int room = TFX_MAX_PARTICLES - alive;
    if (n > room)
        n = room;
    for (int i = 0; i < n; i++) {
        particles[alive].y = 0;
        particles[alive].speed = 2.5f;
        alive++;
    }
    return n;
}

void tfx_step(float dt) {
    for (int i = 0; i < alive; i++)
        particles[i].y += particles[i].speed * dt;
}

int tfx_max_particles(void) { return TFX_MAX_PARTICLES; }
