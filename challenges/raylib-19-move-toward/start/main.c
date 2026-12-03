#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    Vector2 pos = { 200, 150 };
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawCircleV(pos, 15, BLUE);
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
