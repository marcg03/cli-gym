cat > main.c <<'EOF'
#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    int length = 0;
    char *encoded = EncodeDataBase64((const unsigned char *)"raylib", 6, &length);
    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawText(encoded, 20, 20, 20, DARKGRAY);
        EndDrawing();
    }
    MemFree(encoded);
    CloseWindow();
    return 0;
}
EOF
