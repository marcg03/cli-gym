cat > main.c <<'EOF'
#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    Camera2D camera = { .offset = { 200, 150 }, .target = { 200, 150 }, .rotation = 0, .zoom = 2 };
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        BeginMode2D(camera);
        for (int x = 0; x < 400; x += 50) DrawLine(x, 0, x, 300, LIGHTGRAY);
        for (int y = 0; y < 300; y += 50) DrawLine(0, y, 400, y, LIGHTGRAY);
        DrawCircleV(GetScreenToWorld2D(GetMousePosition(), camera), 10, BLUE);
        EndMode2D();
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
EOF
