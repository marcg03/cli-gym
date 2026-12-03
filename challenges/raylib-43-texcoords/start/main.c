#include "raylib.h"
#include "rlgl.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    Texture2D checker = LoadTexture("checker.png");
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        rlSetTexture(checker.id);
        rlBegin(RL_QUADS);
        rlColor4ub(255, 255, 255, 255);
        rlVertex2f(100, 50);    // top left
        rlVertex2f(100, 250);   // bottom left
        rlVertex2f(300, 250);   // bottom right
        rlVertex2f(300, 50);    // top right
        rlEnd();
        rlSetTexture(0);
        EndDrawing();
    }
    UnloadTexture(checker);
    CloseWindow();
    return 0;
}
