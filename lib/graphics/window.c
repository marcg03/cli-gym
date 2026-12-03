// Loaded into the two programs that gym check runs in one window (LD_PRELOAD):
// after InitWindow, it puts the window at the left or right edge of the screen
// ($GYM_WINDOW_SIDE), which is that shared window. It doesn't link raylib: it
// calls whichever raylib the program uses (desktop OpenGL or OpenGL ES).
#define _GNU_SOURCE
#include <dlfcn.h>
#include <stdlib.h>
#include <string.h>

#define RAYLIB(ret, name, ...) ret (*name)(__VA_ARGS__) = dlsym(RTLD_NEXT, #name)

void InitWindow(int width, int height, const char *title) {
    void (*real)(int, int, const char *) = dlsym(RTLD_NEXT, "InitWindow");
    real(width, height, title);
    RAYLIB(void, SetWindowPosition, int, int);
    RAYLIB(int, GetCurrentMonitor, void);
    RAYLIB(int, GetMonitorWidth, int);
    const char *side = getenv("GYM_WINDOW_SIDE");
    if (side) SetWindowPosition(strcmp(side, "left") == 0 ? 0 : GetMonitorWidth(GetCurrentMonitor()) - width, 0);
}
