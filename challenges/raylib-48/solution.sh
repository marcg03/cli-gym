cat > main.c <<'EOF'
#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    RenderTexture2D canvas = LoadRenderTexture(200, 150);
    while (!WindowShouldClose()) {
        BeginTextureMode(canvas);
        ClearBackground(SKYBLUE);
        DrawCircle(100, 75, 50, ORANGE);
        DrawText("offscreen", 40, 65, 20, BLACK);
        EndTextureMode();
        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawTextureRec(canvas.texture, (Rectangle){ 0, 0, 200, -150 }, (Vector2){ 100, 75 }, WHITE);
        EndDrawing();
    }
    UnloadRenderTexture(canvas);
    CloseWindow();
    return 0;
}
EOF
