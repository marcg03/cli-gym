# Answer: Move at a steady speed

```c
float x = 0;
while (!WindowShouldClose()) {
    x += 60 * GetFrameTime();
    BeginDrawing();
    ClearBackground(RAYWHITE);
    DrawRectangle((int)x, 75, 50, 50, RED);
    EndDrawing();
}
```

- `GetFrameTime()` is the time the last frame took, in seconds. Speed times
  that is how far to move this frame, so the speed is the same at 30 or 300
  frames per second.
- `x += 2;` per frame would tie the speed to the frame rate.
- Keep the position in a `float`: at a high frame rate each step is a fraction
  of a pixel, and an `int` would round it away.

**Remember:** `pos += speed * GetFrameTime();` each frame.
