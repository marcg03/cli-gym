cat > main.c <<'EOF'
#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    const char *line = "red,green,blue";
    int count = 0;
    char **parts = TextSplit(line, ',', &count);
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        for (int i = 0; i < count; i++) DrawText(parts[i], 20, 20 + 30 * i, 20, DARKGRAY);
        EndDrawing();
    }
    CloseWindow();
    return 0;
}
EOF
