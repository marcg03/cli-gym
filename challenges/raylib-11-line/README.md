# Answer: Draw a line

```c
DrawLine(0, 0, 400, 300, BLACK);
```

- `DrawLine(x1, y1, x2, y2, color)` draws a one pixel line.
- `DrawLineEx(start, end, thick, color)` takes `Vector2`s and a thickness.
- `GetScreenWidth()` and `GetScreenHeight()` avoid hard-coding the size.

**Remember:** `DrawLine(x1, y1, x2, y2, color)`.
