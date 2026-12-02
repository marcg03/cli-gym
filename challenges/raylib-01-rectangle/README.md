# Answer: Draw a rectangle

```c
BeginDrawing();
ClearBackground(RAYWHITE);
DrawRectangle(100, 100, 200, 100, RED);
EndDrawing();
```

- `DrawRectangle(x, y, width, height, color)` fills a rectangle. (0, 0) is the
  top left corner of the window, and y grows downward.
- Draw between `BeginDrawing()` and `EndDrawing()`, after `ClearBackground`,
  or the clear paints over it.
- raylib has named colors such as `RED`, `BLUE` and `RAYWHITE`, or
  `(Color){ 255, 0, 0, 255 }` for any RGBA.

**Remember:** `DrawRectangle(x, y, w, h, color)`, from the top left.
