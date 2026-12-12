#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    int clicks = 0;
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawText(TextFormat("%d", clicks), 20, 20, 40, BLACK);
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
