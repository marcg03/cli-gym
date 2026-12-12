sed -i -e 's/SetTargetFPS(30);/&\n    Texture2D checker = LoadTexture("checker.png");/' \
       -e 's/ClearBackground(RAYWHITE);/&\n        DrawTexture(checker, 100, 50, WHITE);/' \
       -e 's/    CloseWindow();/    UnloadTexture(checker);\n&/' main.c
