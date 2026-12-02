#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawRectangle(150, 110, 40, 40, RED);
        DrawCircle(230, 150, 20, BLUE);
        DrawText("zoom", 170, 180, 20, DARKGRAY);
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
