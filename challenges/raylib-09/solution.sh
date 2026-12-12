cat > main.c <<'EOF'
#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawCircleV(GetMousePosition(), 15, BLUE);
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
EOF
