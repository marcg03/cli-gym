cat > main.c <<'EOF'
#include "raylib.h"

int main(void) {
    InitWindow(400, 300, "drill");
    SetTargetFPS(60);
    Vector2 p = { 40, 40 };
    AutomationEventList moves = LoadAutomationEventList("moves.rae");
    int frame = 0;
    while (!WindowShouldClose()) {
        for (unsigned int i = 0; i < moves.count; i++)
            if (moves.events[i].frame == frame) PlayAutomationEvent(moves.events[i]);
        frame++;
        float d = 200 * GetFrameTime();
        if (IsKeyDown(KEY_RIGHT)) p.x += d;
        if (IsKeyDown(KEY_LEFT)) p.x -= d;
        if (IsKeyDown(KEY_DOWN)) p.y += d;
        if (IsKeyDown(KEY_UP)) p.y -= d;
        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawRectangleV(p, (Vector2){ 40, 40 }, RED);
        EndDrawing();
    }
    UnloadAutomationEventList(moves);
    CloseWindow();
    return 0;
}
EOF
