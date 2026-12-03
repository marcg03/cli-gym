cat > main.c <<'EOF'
#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    Image image = GenImageChecked(200, 200, 25, 25, RED, BLUE);
    Texture2D board = LoadTextureFromImage(image);
    UnloadImage(image);
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawTexture(board, 100, 50, WHITE);
        EndDrawing();
    }
    UnloadTexture(board);
    CloseWindow();
    return 0;
}
EOF
