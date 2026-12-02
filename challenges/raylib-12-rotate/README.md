# Answer: Turn a rectangle

```c
DrawRectanglePro((Rectangle){ 200, 150, 100, 50 }, (Vector2){ 50, 25 }, 45, ORANGE);
```

- `DrawRectanglePro(rec, origin, rotation, color)`: rec's x and y say where
  the origin goes, and the rectangle turns around that origin.
- origin is measured from the rectangle's own top left, so its center is
  (width / 2, height / 2). With origin (0, 0) it turns around its corner.
- Angles are in degrees; positive turns clockwise on screen.

**Remember:** `DrawRectanglePro(rec, origin, degrees, color)`, origin from the rectangle's corner.
