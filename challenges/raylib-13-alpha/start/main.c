#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawCircle(170, 150, 60, RED);
        DrawCircle(230, 150, 60, BLUE);
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
