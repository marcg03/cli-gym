// Loaded into the programs that gym check runs side by side (LD_PRELOAD):
// after InitWindow, it titles the window $GYM_WINDOW_TITLE and puts it left or
// right of the screen's center ($GYM_WINDOW_SIDE). It doesn't link raylib: it
// calls whichever raylib the program uses (desktop OpenGL or OpenGL ES).
#define _GNU_SOURCE
#include <dlfcn.h>
#include <stdlib.h>
#include <string.h>

#define RAYLIB(ret, name, ...) ret (*name)(__VA_ARGS__) = dlsym(RTLD_NEXT, #name)

void InitWindow(int width, int height, const char *title) {
    void (*real)(int, int, const char *) = dlsym(RTLD_NEXT, "InitWindow");
    real(width, height, title);
    RAYLIB(void, SetWindowTitle, const char *);
    RAYLIB(void, SetWindowPosition, int, int);
    RAYLIB(int, GetCurrentMonitor, void);
    RAYLIB(int, GetMonitorWidth, int);
    RAYLIB(int, GetMonitorHeight, int);
    const char *t = getenv("GYM_WINDOW_TITLE"), *side = getenv("GYM_WINDOW_SIDE");
    if (t) SetWindowTitle(t);
    if (side) {
        int m = GetCurrentMonitor(), cx = GetMonitorWidth(m) / 2;
        int x = strcmp(side, "left") == 0 ? cx - width - 10 : cx + 10;
        SetWindowPosition(x, (GetMonitorHeight(m) - height) / 2);
    }
}
