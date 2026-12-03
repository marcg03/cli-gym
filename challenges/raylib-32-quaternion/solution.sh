cat > main.c <<'EOF'
#include "raylib.h"
#include "raymath.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    Camera3D camera = { .position = { 4, 4, 4 }, .target = { 0, 0, 0 }, .up = { 0, 1, 0 }, .fovy = 45, .projection = CAMERA_PERSPECTIVE };
    Model model = LoadModelFromMesh(GenMeshCube(2, 1, 1));
    while (!WindowShouldClose()) {
        model.transform = QuaternionToMatrix(QuaternionFromAxisAngle((Vector3){ 0, 1, 0 }, 90 * DEG2RAD * GetTime()));
        BeginDrawing();
        ClearBackground(RAYWHITE);
        BeginMode3D(camera);
        DrawModel(model, (Vector3){ 0, 0, 0 }, 1, RED);
        DrawModelWires(model, (Vector3){ 0, 0, 0 }, 1, BLACK);
        EndMode3D();
        EndDrawing();
    }
    UnloadModel(model);
    CloseWindow();
    return 0;
}
EOF
