cat > main.c <<'EOF'
#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    int count = 0;
    FilePathList files = LoadDirectoryFiles("assets");
    for (unsigned int i = 0; i < files.count; i++)
        if (IsFileExtension(files.paths[i], ".png")) count++;
    UnloadDirectoryFiles(files);
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawText(TextFormat("%d", count), 20, 20, 20, DARKGRAY);
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
EOF
