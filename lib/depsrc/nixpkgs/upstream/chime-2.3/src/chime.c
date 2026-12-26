#include "chime.h"

/* Each note is this many hertz above the last one. */
#define CHIME_STEP 110

int chime_pitch(int note) { return 440 + note * CHIME_STEP; }
