cat > main.c <<'EOF'
#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    Texture2D walk = LoadTexture("walk.png");
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        int frame = (int)(GetTime() * 8) % 4;
        DrawTextureRec(walk, (Rectangle){ frame * 64, 0, 64, 64 }, (Vector2){ 168, 118 }, WHITE);
        EndDrawing();
    }
    UnloadTexture(walk);
    CloseWindow();
    return 0;
}
EOF
