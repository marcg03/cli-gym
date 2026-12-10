#include "raylib.h"
#include "raymath.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    Camera3D camera = { .position = { 0, 6, 12 }, .target = { 0, 0, 0 }, .up = { 0, 1, 0 }, .fovy = 45, .projection = CAMERA_PERSPECTIVE };
    Shader shader = LoadShader("shader.vert", "shader.frag");
    Mesh cube = GenMeshCube(1, 1, 1);
    Material material = LoadMaterialDefault();
    material.shader = shader;
    material.maps[MATERIAL_MAP_DIFFUSE].color = RED;
    Matrix transforms[10];
    for (int i = 0; i < 10; i++) transforms[i] = MatrixIdentity();
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        BeginMode3D(camera);
        DrawMeshInstanced(cube, material, transforms, 10);  // 10 copies in one draw call
        DrawGrid(20, 1);
        EndMode3D();
        EndDrawing();
    }
    UnloadMesh(cube);
    UnloadShader(shader);
    CloseWindow();
    return 0;
}
