#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawRectangle(100, 100, 200, 100, RED);
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
