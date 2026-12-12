#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    Texture2D checker = LoadTexture("checker.png");
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        EndDrawing();
    }
    UnloadTexture(checker);
    CloseWindow();
    return 0;
}
