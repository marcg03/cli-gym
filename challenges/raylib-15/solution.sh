cat > main.c <<'EOF'
#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    Shader shader = LoadShader(0, "shader.frag");
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        BeginShaderMode(shader);
        DrawRectangle(100, 100, 200, 100, RED);
        EndShaderMode();
        EndDrawing();
    }
    UnloadShader(shader);
    CloseWindow();
    return 0;
}
EOF
