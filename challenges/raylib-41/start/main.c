#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawRectangle(-50, -50, 100, 100, RED);  // centered on (0, 0)
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
