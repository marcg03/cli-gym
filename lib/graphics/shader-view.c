// Draws the fragment shader given as argument over the whole window.
#include "raylib.h"
#include "rlgl.h"

int main(int argc, char **argv) {
    if (argc != 2) return 2;
    SetTraceLogLevel(LOG_WARNING);
    InitWindow(256, 256, "shader");
    Shader shader = LoadShader(0, argv[1]);
    if (!IsShaderValid(shader) || shader.id == rlGetShaderIdDefault()) return 1;
    float resolution[2] = { 256, 256 };
    SetShaderValue(shader, GetShaderLocation(shader, "resolution"), resolution, SHADER_UNIFORM_VEC2);
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(BLACK);
        BeginShaderMode(shader);
        DrawRectangle(0, 0, 256, 256, WHITE);
        EndShaderMode();
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
