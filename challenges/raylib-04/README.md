# Answer: Draw a picture

```c
InitWindow(400, 300, "drill");
Texture2D checker = LoadTexture("checker.png");
...
    DrawTexture(checker, 100, 50, WHITE);
...
UnloadTexture(checker);
CloseWindow();
```

- `LoadTexture` reads the file and uploads it to the GPU, so it needs an open
  window: call it after `InitWindow`, once, not in the loop.
- `DrawTexture(texture, x, y, tint)` draws it from its top left corner. The
  tint multiplies every pixel: `WHITE` keeps the colors as they are.
- The path is relative to the folder the program runs in.

**Remember:** load after `InitWindow`, `DrawTexture(tex, x, y, WHITE)` each frame.
