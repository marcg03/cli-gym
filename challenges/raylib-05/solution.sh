sed -i -e 's/SetTargetFPS(30);/&\n    float x = 0;/' \
       -e 's/BeginDrawing();/x += 60 * GetFrameTime();\n        &/' \
       -e 's/ClearBackground(RAYWHITE);/&\n        DrawRectangle((int)x, 75, 50, 50, RED);/' main.c
