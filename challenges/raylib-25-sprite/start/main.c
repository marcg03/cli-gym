#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    Texture2D walk = LoadTexture("walk.png");
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        EndDrawing();
    }
    UnloadTexture(walk);
    CloseWindow();
    return 0;
}
