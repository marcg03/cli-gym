cat > main.c <<'EOF'
#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    Vector2 pos = { 180, 130 };
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        float step = 200 * GetFrameTime();
        if (IsKeyDown(KEY_RIGHT)) pos.x += step;
        if (IsKeyDown(KEY_LEFT)) pos.x -= step;
        if (IsKeyDown(KEY_DOWN)) pos.y += step;
        if (IsKeyDown(KEY_UP)) pos.y -= step;
        DrawRectangleV(pos, (Vector2){ 40, 40 }, RED);
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
EOF
