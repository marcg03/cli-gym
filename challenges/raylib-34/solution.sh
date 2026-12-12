cat > main.c <<'EOF'
#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    char *note = LoadFileText("note.txt");
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawText(note, 20, 20, 20, DARKGRAY);
        EndDrawing();
    }
    UnloadFileText(note);
    CloseWindow();
    return 0;
}
EOF
