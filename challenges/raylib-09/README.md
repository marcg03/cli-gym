# Answer: Follow the mouse

```c
DrawCircleV(GetMousePosition(), 15, BLUE);
```

- `GetMousePosition()` is a `Vector2` in window pixels, from the top left.
- The `V` variants take a `Vector2` instead of separate x and y:
  `DrawCircleV`, `DrawRectangleV`, `DrawLineV`.
- `GetMouseWheelMove()` and `GetMouseDelta()` are the other mouse readings.

**Remember:** `GetMousePosition()` gives a `Vector2`; pass it to a `...V` call.
