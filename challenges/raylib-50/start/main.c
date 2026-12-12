#include "raylib.h"
#include "rlgl.h"

#define N 128  // the grid: N x N cells, one texel each

int main(void) {
    InitWindow(512, 512, "drill");
    SetTargetFPS(30);
    SetRandomSeed(1);
    Image seed = GenImageWhiteNoise(N, N, 0.3f);
    Texture2D start = LoadTextureFromImage(seed);
    UnloadImage(seed);
    RenderTexture2D state = LoadRenderTexture(N, N);
    BeginTextureMode(state);
    DrawTexture(start, 0, 0, WHITE);
    EndTextureMode();
    Shader step = LoadShader(0, "shader.frag");
    while (!WindowShouldClose()) {
        // One step: the shader reads state, every texel of state gets the result.
        BeginTextureMode(state);
        rlDisableColorBlend();  // write the shader's output as is
        BeginShaderMode(step);
        DrawTexture(state.texture, 0, 0, WHITE);
        EndShaderMode();
        rlEnableColorBlend();
        EndTextureMode();
        BeginDrawing();
        DrawTexturePro(state.texture, (Rectangle){ 0, 0, N, -N }, (Rectangle){ 0, 0, 512, 512 }, (Vector2){ 0, 0 }, 0, WHITE);
        EndDrawing();
    }
    UnloadShader(step);
    UnloadRenderTexture(state);
    UnloadTexture(start);
    CloseWindow();
    return 0;
}
