cat > main.c <<'EOF'
#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawRectanglePro((Rectangle){ 200, 150, 100, 50 }, (Vector2){ 50, 25 }, 45, ORANGE);
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
EOF
