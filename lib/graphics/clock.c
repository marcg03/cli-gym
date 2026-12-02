// Loaded into every program that render runs (LD_PRELOAD). It gives raylib a
// fake clock, so a run is the same every time: during frame n, GetTime() is
// n / 50 and GetFrameTime() is 1 / 50, however fast the CPU draws. (50, not
// the usual 60, so a program that assumes 60 frames per second shows it.) It saves
// the frames listed in $RENDER_FRAMES as frame-<n>.png in $RENDER_DIR, then
// ends the program.
#define _GNU_SOURCE
#include <dlfcn.h>
#include <stdio.h>
#include <stdlib.h>
#include "raylib.h"
#include "rlgl.h"

static long frame = 0;

double GetTime(void) { return frame / 50.0; }
float GetFrameTime(void) { return 1.0f / 50.0f; }
void SetTargetFPS(int fps) { (void)fps; }  // draw as fast as possible

void InitWindow(int width, int height, const char *title) {
    void (*real)(int, int, const char *) = dlsym(RTLD_NEXT, "InitWindow");
    real(width, height, title);
    SetRandomSeed(1);  // the same "random" values every run
}

void EndDrawing(void) {
    void (*real)(void) = dlsym(RTLD_NEXT, "EndDrawing");
    char *list = getenv("RENDER_FRAMES"), *end;
    long last = -1;
    for (long n = strtol(list, &end, 10); end != list; n = strtol(list, &end, 10)) {
        list = end;
        if (n > last) last = n;
        if (n != frame) continue;
        rlDrawRenderBatchActive();
        Image image = LoadImageFromScreen();
        char path[4096];
        snprintf(path, sizeof path, "%s/frame-%ld.png", getenv("RENDER_DIR"), frame);
        ExportImage(image, path);
        UnloadImage(image);
    }
    if (frame >= last) exit(0);
    real();
    frame++;
}
