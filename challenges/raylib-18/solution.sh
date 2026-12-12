cat > main.c <<'EOF'
#include "raylib.h"
#include "raymath.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    Vector2 player = { 60, 60 };
    while (!WindowShouldClose()) {
        float d = 200 * GetFrameTime();
        if (IsKeyDown(KEY_RIGHT)) player.x += d;
        if (IsKeyDown(KEY_LEFT)) player.x -= d;
        if (IsKeyDown(KEY_DOWN)) player.y += d;
        if (IsKeyDown(KEY_UP)) player.y -= d;
        Camera2D camera = { .offset = { 200, 150 }, .target = player, .rotation = 0, .zoom = 1 };
        BeginDrawing();
        ClearBackground(RAYWHITE);
        BeginMode2D(camera);
        for (int x = 0; x < 800; x += 50)
            for (int y = 0; y < 600; y += 50)
                DrawRectangleLines(x, y, 50, 50, LIGHTGRAY);
        DrawRectangleV(Vector2Subtract(player, (Vector2){ 15, 15 }), (Vector2){ 30, 30 }, RED);
        EndMode2D();
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
EOF
