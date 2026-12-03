#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    int size = 0, packed = 0;
    unsigned char *data = LoadFileData("note.txt", &size);
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawText(TextFormat("%d -> %d bytes", size, packed), 20, 20, 20, DARKGRAY);
        EndDrawing();
    }
    UnloadFileData(data);
    CloseWindow();
    return 0;
}
