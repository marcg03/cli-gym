# Answer: Check a collision

```c
DrawRectangleRec(wall, CheckCollisionRecs(player, wall) ? GREEN : BLUE);
```

- `CheckCollisionRecs(a, b)`: do two rectangles overlap.
- The family: `CheckCollisionCircles`, `CheckCollisionCircleRec`,
  `CheckCollisionPointRec(point, rec)` (point first), `CheckCollisionPointCircle`,
  `CheckCollisionLines`. `GetCollisionRec(a, b)` gives the overlap itself.

**Remember:** `CheckCollisionRecs(a, b)`; point tests take the point first.
