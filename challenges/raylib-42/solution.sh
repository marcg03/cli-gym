cat > main.c <<'EOF'
#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    Texture2D checker = LoadTexture("checker.png");
    SetTextureWrap(checker, TEXTURE_WRAP_REPEAT);
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawTextureRec(checker, (Rectangle){ 0, 0, 3 * 128, 2 * 96 }, (Vector2){ 8, 54 }, WHITE);
        EndDrawing();
    }
    UnloadTexture(checker);
    CloseWindow();
    return 0;
}
EOF
