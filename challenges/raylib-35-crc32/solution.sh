cat > main.c <<'EOF'
#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    int size = 0;
    unsigned char *data = LoadFileData("note.txt", &size);
    unsigned int crc = ComputeCRC32(data, size);
    UnloadFileData(data);
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawText(TextFormat("%08X", crc), 20, 20, 20, DARKGRAY);
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
EOF
