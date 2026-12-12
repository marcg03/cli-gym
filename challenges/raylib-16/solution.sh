cat > main.c <<'EOF'
#include "raylib.h"

int main(void) {
    SetConfigFlags(FLAG_MSAA_4X_HINT);
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawRectanglePro((Rectangle){ 200, 150, 160, 160 }, (Vector2){ 80, 80 }, 30, MAROON);
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
EOF
