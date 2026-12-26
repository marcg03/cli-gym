#include <stdlib.h>
#include "tinyfx.h"

const char *tfx_preset_dir(void) {
    const char *dir = getenv("TFX_PRESETS");
    return dir ? dir : "/usr/share/tinyfx";
}
