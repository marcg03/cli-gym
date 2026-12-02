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
            DrawRectangle(150, 110, 40, 40, RED);
            DrawCircle(230, 150, 20, BLUE);
            DrawText("zoom", 170, 180, 20, DARKGRAY);
        EndMode2D();
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
EOF
