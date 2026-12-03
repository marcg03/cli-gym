#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    Camera3D camera = { .position = { 5, 4, 5 }, .target = { 0, 0, 0 }, .up = { 0, 1, 0 }, .fovy = 45, .projection = CAMERA_PERSPECTIVE };
    Shader shader = LoadShader("shader.vert", "shader.frag");
    int timeLoc = GetShaderLocation(shader, "time");
    Model plane = LoadModelFromMesh(GenMeshPlane(6, 6, 48, 48));
    plane.materials[0].shader = shader;
    while (!WindowShouldClose()) {
        float t = GetTime();
        SetShaderValue(shader, timeLoc, &t, SHADER_UNIFORM_FLOAT);
        BeginDrawing();
        ClearBackground(RAYWHITE);
        BeginMode3D(camera);
        DrawModelWires(plane, (Vector3){ 0, 0, 0 }, 1, DARKBLUE);
        EndMode3D();
        EndDrawing();
    }
    UnloadModel(plane);
    UnloadShader(shader);
    CloseWindow();
    return 0;
}
