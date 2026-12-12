#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        // Draw this into the 200x150 render texture `canvas` instead:
        DrawRectangle(0, 0, 200, 150, SKYBLUE);
        DrawCircle(100, 75, 50, ORANGE);
        DrawText("offscreen", 40, 65, 20, BLACK);
        // ...then show it here:
        // DrawTextureRec(canvas.texture, (Rectangle){ 0, 0, 200, -150 }, (Vector2){ 100, 75 }, WHITE);
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
