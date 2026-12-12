cat > main.c <<'EOF'
#include "raylib.h"
#include "raymath.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    Vector2 center = { 200, 150 };
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        Vector2 tip = Vector2Add(center, Vector2Rotate((Vector2){ 100, 0 }, 90 * DEG2RAD * GetTime()));
        DrawLineEx(center, tip, 3, BLACK);
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
EOF
