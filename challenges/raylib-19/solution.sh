cat > main.c <<'EOF'
#include "raylib.h"
#include "raymath.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    Vector2 pos = { 200, 150 };
    while (!WindowShouldClose()) {
        pos = Vector2MoveTowards(pos, GetMousePosition(), 150 * GetFrameTime());
        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawCircleV(pos, 15, BLUE);
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
EOF
