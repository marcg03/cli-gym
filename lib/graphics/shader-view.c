// Draws the fragment shader given as argument over the whole window. The shader
// gets `uniform vec2 resolution` (the window size) and `uniform float time`
// (seconds since the start). If the shader's folder has image.png, the shader
// draws that picture, stretched over the window: it is `texture0`, with
// `fragTexCoord` from (0, 0) at the top left to (1, 1) at the bottom right.
// A shader.vert next to it replaces raylib's default vertex shader.
#include "raylib.h"

int main(int argc, char **argv) {
    if (argc != 2) return 2;
    InitWindow(256, 256, "shader");
    Shader shader = LoadShader(FileExists("shader.vert") ? "shader.vert" : 0, argv[1]);
    float resolution[2] = { 256, 256 };
    SetShaderValue(shader, GetShaderLocation(shader, "resolution"), resolution, SHADER_UNIFORM_VEC2);
    int timeLoc = GetShaderLocation(shader, "time");
    Texture2D image = { 0 };
    if (FileExists("image.png")) image = LoadTexture("image.png");
    while (!WindowShouldClose()) {
        float time = (float)GetTime();
        SetShaderValue(shader, timeLoc, &time, SHADER_UNIFORM_FLOAT);
        BeginDrawing();
        ClearBackground(BLACK);
        BeginShaderMode(shader);
        if (image.id) DrawTexturePro(image, (Rectangle){ 0, 0, image.width, image.height },
                                     (Rectangle){ 0, 0, 256, 256 }, (Vector2){ 0, 0 }, 0, WHITE);
        else DrawRectangle(0, 0, 256, 256, WHITE);
        EndShaderMode();
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
