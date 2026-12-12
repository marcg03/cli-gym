#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    Vector2 pos = { 180, 130 };
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawRectangleV(pos, (Vector2){ 40, 40 }, RED);
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
