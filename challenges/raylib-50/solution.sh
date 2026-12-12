cat > main.c <<'EOF'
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
    RenderTexture2D src = LoadRenderTexture(N, N), dst = LoadRenderTexture(N, N);
    BeginTextureMode(src);
    DrawTexture(start, 0, 0, WHITE);
    EndTextureMode();
    Shader step = LoadShader(0, "shader.frag");
    while (!WindowShouldClose()) {
        // One step: the shader reads src, every texel of dst gets the result.
        BeginTextureMode(dst);
        rlDisableColorBlend();  // write the shader's output as is
        BeginShaderMode(step);
        DrawTexture(src.texture, 0, 0, WHITE);
        EndShaderMode();
        rlEnableColorBlend();
        EndTextureMode();
        RenderTexture2D t = src; src = dst; dst = t;
        BeginDrawing();
        DrawTexturePro(src.texture, (Rectangle){ 0, 0, N, -N }, (Rectangle){ 0, 0, 512, 512 }, (Vector2){ 0, 0 }, 0, WHITE);
        EndDrawing();
    }
    UnloadShader(step);
    UnloadRenderTexture(src);
    UnloadRenderTexture(dst);
    UnloadTexture(start);
    CloseWindow();
    return 0;
}
EOF
