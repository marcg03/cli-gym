#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    Shader shader = LoadShader("shader.vert", "shader.frag");
    int timeLoc = GetShaderLocation(shader, "time");
    while (!WindowShouldClose()) {
        float t = GetTime();
        SetShaderValue(shader, timeLoc, &t, SHADER_UNIFORM_FLOAT);
        BeginDrawing();
        ClearBackground(RAYWHITE);
        BeginShaderMode(shader);
        DrawRectangle(150, 100, 100, 100, RED);
        EndShaderMode();
        EndDrawing();
    }
    UnloadShader(shader);
    CloseWindow();
    return 0;
}
