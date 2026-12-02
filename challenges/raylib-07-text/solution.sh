cat > main.c <<'EOF'
#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawText("Hello, raylib", 20, 20, 30, DARKGRAY);
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
EOF
