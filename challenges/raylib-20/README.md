# Answer: Turn a vector

```c
Vector2 tip = Vector2Add(center, Vector2Rotate((Vector2){ 100, 0 }, 90 * DEG2RAD * GetTime()));
DrawLineV(center, tip, BLACK);
```

- `Vector2Rotate(v, angle)` takes radians: multiply degrees by `DEG2RAD`
  (`RAD2DEG` goes back).
- Screen y points down, so a positive angle turns clockwise on screen.
- It rotates around (0, 0): rotate the offset, then add the center.

**Remember:** `Vector2Rotate(offset, deg * DEG2RAD)` then add the center; positive = clockwise.
