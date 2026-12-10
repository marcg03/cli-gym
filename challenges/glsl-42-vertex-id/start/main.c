#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    Shader shader = LoadShader("shader.vert", "shader.frag");
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        BeginShaderMode(shader);
        DrawRectangle(100, 50, 200, 200, WHITE);
        EndShaderMode();
        EndDrawing();
    }
    UnloadShader(shader);
    CloseWindow();
    return 0;
}
