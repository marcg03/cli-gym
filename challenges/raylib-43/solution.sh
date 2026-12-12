cat > main.c <<'EOF'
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
        rlTexCoord2f(0, 0); rlVertex2f(100, 50);    // top left
        rlTexCoord2f(0, 1); rlVertex2f(100, 250);   // bottom left
        rlTexCoord2f(1, 1); rlVertex2f(300, 250);   // bottom right
        rlTexCoord2f(1, 0); rlVertex2f(300, 50);    // top right
        rlEnd();
        rlSetTexture(0);
        EndDrawing();
    }
    UnloadTexture(checker);
    CloseWindow();
    return 0;
}
EOF
