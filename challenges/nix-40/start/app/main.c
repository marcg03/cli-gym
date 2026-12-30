#include <stdio.h>
#include <chime.h>
#include <tinyfx.h>

int main(void) {
    int sparks = tfx_emit(1000);
    tfx_step(0.1f);
    printf("tinyfx %s: %d of 1000 sparks, at most %d\n",
           TFX_VERSION, sparks, tfx_max_particles());
    printf("chime at %d Hz\n", chime_pitch(3));
}
