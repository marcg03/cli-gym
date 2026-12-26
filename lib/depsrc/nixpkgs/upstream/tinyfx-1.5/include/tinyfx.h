#ifndef TINYFX_H
#define TINYFX_H

#define TFX_VERSION "1.5"

/* Particles alive at once. tfx_emit drops the rest. */
#define TFX_MAX_PARTICLES 256

/* Emit n particles; returns how many there was room for. */
int tfx_emit(int n);

/* Advance every particle by dt seconds. */
void tfx_step(float dt);

/* The most particles this build of the library keeps alive. */
int tfx_max_particles(void);

/* Folder with the preset effects. */
const char *tfx_preset_dir(void);

#endif
