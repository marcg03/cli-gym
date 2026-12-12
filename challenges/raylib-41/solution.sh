cat > main.c <<'EOF'
#include "raylib.h"
#include "rlgl.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        rlPushMatrix();
        rlTranslatef(200, 150, 0);
        rlRotatef(30, 0, 0, 1);
        DrawRectangle(-50, -50, 100, 100, RED);  // centered on (0, 0)
        rlPopMatrix();
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
EOF
