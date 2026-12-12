cat > main.c <<'EOF'
#include "raylib.h"
#include "raymath.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    float x = 200;
    while (!WindowShouldClose()) {
        x = Lerp(x, GetMouseX(), 0.1f);
        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawRectangle((int)x - 25, 125, 50, 50, RED);
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
EOF
