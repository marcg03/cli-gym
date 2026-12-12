cat > main.c <<'EOF'
#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    Camera3D camera = { .position = { 4, 4, 4 }, .target = { 0, 0, 0 }, .up = { 0, 1, 0 }, .fovy = 45, .projection = CAMERA_PERSPECTIVE };
    while (!WindowShouldClose()) {
        UpdateCamera(&camera, CAMERA_ORBITAL);
        BeginDrawing();
        ClearBackground(RAYWHITE);
        BeginMode3D(camera);
        DrawCube((Vector3){ 0, 0, 0 }, 2, 2, 2, RED);
        DrawCubeWires((Vector3){ 0, 0, 0 }, 2, 2, 2, BLACK);
        DrawGrid(10, 1);
        EndMode3D();
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
EOF
