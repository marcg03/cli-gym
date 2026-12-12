cat > main.c <<'EOF'
#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    RenderTexture2D target = LoadRenderTexture(400, 300);
    while (!WindowShouldClose()) {
        BeginTextureMode(target);
        ClearBackground(RAYWHITE);
        DrawRectangle(20, 20, 120, 60, RED);
        DrawText("TOP", 40, 35, 30, WHITE);
        EndTextureMode();
        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawTextureRec(target.texture, (Rectangle){ 0, 0, target.texture.width, -target.texture.height }, (Vector2){ 0, 0 }, WHITE);
        EndDrawing();
    }
    UnloadRenderTexture(target);
    CloseWindow();
    return 0;
}
EOF
