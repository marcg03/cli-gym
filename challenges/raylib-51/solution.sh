cat > main.c <<'EOF'
#include "raylib.h"
#include "rlgl.h"

#define P 32  // P x P particles, one texel each

// A render texture with 32-bit float RGBA texels: LoadRenderTexture makes 8-bit ones.
RenderTexture2D LoadFloatTarget(int w, int h) {
    RenderTexture2D t = { 0 };
    t.id = rlLoadFramebuffer();
    t.texture = (Texture2D){ rlLoadTexture(0, w, h, PIXELFORMAT_UNCOMPRESSED_R32G32B32A32, 1),
                             w, h, 1, PIXELFORMAT_UNCOMPRESSED_R32G32B32A32 };
    rlFramebufferAttach(t.id, t.texture.id, RL_ATTACHMENT_COLOR_CHANNEL0, RL_ATTACHMENT_TEXTURE2D, 0);
    return t;
}

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(30);
    SetRandomSeed(1);
    RenderTexture2D src = LoadFloatTarget(P, P), dst = LoadFloatTarget(P, P);
    // Start state: position in rg (pixels), velocity in ba (pixels per second).
    float start[P * P * 4];
    for (int i = 0; i < P * P; i++) {
        start[4 * i + 0] = GetRandomValue(0, 400);
        start[4 * i + 1] = GetRandomValue(0, 150);
        start[4 * i + 2] = GetRandomValue(-100, 100);
        start[4 * i + 3] = 0;
    }
    rlUpdateTexture(src.texture.id, 0, 0, P, P, PIXELFORMAT_UNCOMPRESSED_R32G32B32A32, start);
    Shader step = LoadShader(0, "shader.frag");
    while (!WindowShouldClose()) {
        BeginTextureMode(dst);
        rlDisableColorBlend();  // write the shader's output as is
        BeginShaderMode(step);
        DrawTexture(src.texture, 0, 0, WHITE);
        EndShaderMode();
        rlEnableColorBlend();
        EndTextureMode();
        RenderTexture2D t = src; src = dst; dst = t;
        // Read the state back to draw each particle as a dot.
        float *state = rlReadTexturePixels(src.texture.id, P, P, PIXELFORMAT_UNCOMPRESSED_R32G32B32A32);
        BeginDrawing();
        ClearBackground(RAYWHITE);
        for (int i = 0; i < P * P; i++) DrawCircle(state[4 * i], state[4 * i + 1], 2, DARKBLUE);
        EndDrawing();
        MemFree(state);
    }
    UnloadShader(step);
    CloseWindow();
    return 0;
}
EOF
