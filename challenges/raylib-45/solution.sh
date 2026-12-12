cat > main.c <<'EOF'
#include "raylib.h"
#include "raymath.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    Camera2D camera = { .offset = { 200, 150 }, .target = { 200, 150 }, .rotation = 0, .zoom = 1 };
    while (!WindowShouldClose()) {
        float wheel = GetMouseWheelMove();
        if (wheel != 0) {
            Vector2 mouse = GetMousePosition();
            camera.target = GetScreenToWorld2D(mouse, camera);
            camera.offset = mouse;
            camera.zoom = Clamp(camera.zoom * (1 + 0.2f * wheel), 0.25f, 8);
        }
        BeginDrawing();
        ClearBackground(RAYWHITE);
        BeginMode2D(camera);
        for (int x = 0; x <= 400; x += 50) DrawLine(x, 0, x, 300, LIGHTGRAY);
        for (int y = 0; y <= 300; y += 50) DrawLine(0, y, 400, y, LIGHTGRAY);
        DrawRectangle(175, 125, 50, 50, RED);
        EndMode2D();
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
EOF
