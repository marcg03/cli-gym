cat > main.c <<'EOF'
#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    Rectangle wall = { 150, 100, 100, 100 };
    while (!WindowShouldClose()) {
        Rectangle player = { GetMouseX() - 25, GetMouseY() - 25, 50, 50 };
        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawRectangleRec(wall, CheckCollisionRecs(player, wall) ? GREEN : BLUE);
        DrawRectangleRec(player, RED);
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
EOF
