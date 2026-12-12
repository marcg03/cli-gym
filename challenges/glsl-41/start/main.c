#include "raylib.h"
#include "raymath.h"
#include "rlgl.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    Camera3D camera = { .position = { 0, 2, 5 }, .target = { 0, 0, 0 }, .up = { 0, 1, 0 }, .fovy = 45, .projection = CAMERA_PERSPECTIVE };
    Shader shader = LoadShader(0, "shader.frag");
    Model plane = LoadModelFromMesh(GenMeshPlane(2, 2, 1, 1));
    plane.materials[0].shader = shader;
    rlDisableBackfaceCulling();  // draw both sides
    while (!WindowShouldClose()) {
        plane.transform = MatrixRotateX(GetTime());  // flips over and over
        BeginDrawing();
        ClearBackground(RAYWHITE);
        BeginMode3D(camera);
        DrawModel(plane, (Vector3){ 0, 0, 0 }, 1, WHITE);
        EndMode3D();
        EndDrawing();
    }
    UnloadModel(plane);
    UnloadShader(shader);
    CloseWindow();
    return 0;
}
