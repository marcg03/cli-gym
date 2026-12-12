cat > main.c <<'EOF'
#include "raylib.h"
#include "raymath.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    Vector2 p = { 175, 125 };
    while (!WindowShouldClose()) {
        float d = 200 * GetFrameTime();
        if (IsKeyDown(KEY_RIGHT)) p.x += d;
        if (IsKeyDown(KEY_LEFT)) p.x -= d;
        if (IsKeyDown(KEY_DOWN)) p.y += d;
        if (IsKeyDown(KEY_UP)) p.y -= d;
        p.x = Clamp(p.x, 0, 400 - 50);
        p.y = Clamp(p.y, 0, 300 - 50);
        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawRectangleV(p, (Vector2){ 50, 50 }, RED);
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
EOF
