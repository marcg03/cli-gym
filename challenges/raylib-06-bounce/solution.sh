sed -i -e 's/SetTargetFPS(30);/&\n    float x = 20, speed = 180;/' \
       -e 's/BeginDrawing();/x += speed * GetFrameTime();\n        if (x + 20 >= 400) speed = -180;\n        if (x - 20 <= 0) speed = 180;\n        &/' \
       -e 's/ClearBackground(RAYWHITE);/&\n        DrawCircle((int)x, 150, 20, BLUE);/' main.c
