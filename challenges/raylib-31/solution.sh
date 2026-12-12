cat > main.c <<'EOF'
#include "raylib.h"
#include "raymath.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    Camera3D camera = { .position = { 4, 4, 4 }, .target = { 0, 0, 0 }, .up = { 0, 1, 0 }, .fovy = 45, .projection = CAMERA_PERSPECTIVE };
    while (!WindowShouldClose()) {
        Vector3 pos = Vector3Transform((Vector3){ 3, 0, 0 }, MatrixRotateY(GetTime() * 2 * PI / 4));
        BeginDrawing();
        ClearBackground(RAYWHITE);
        BeginMode3D(camera);
        DrawSphere(pos, 0.5f, BLUE);
        DrawGrid(10, 1);
        EndMode3D();
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
EOF
