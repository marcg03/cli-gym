# Answer: Draw a circle

```c
DrawCircle(200, 150, 50, BLUE);
```

- `DrawCircle(centerX, centerY, radius, color)` takes the center, unlike
  `DrawRectangle`, which takes the top left corner.
- `DrawCircleLines` draws only the outline, `DrawCircleV` takes the center as a
  `Vector2`.

**Remember:** `DrawCircle(cx, cy, r, color)`, from the center.
