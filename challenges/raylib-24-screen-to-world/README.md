# Answer: Find the mouse in the world

```c
DrawCircleV(GetScreenToWorld2D(GetMousePosition(), camera), 10, BLUE);
```

- The mouse is in screen pixels; inside `BeginMode2D` you draw in world
  units. `GetScreenToWorld2D(point, camera)` converts.
- `GetWorldToScreen2D(point, camera)` goes the other way (for a HUD label
  over a world object). 3D: `GetScreenToWorldRay`, `GetWorldToScreen`.

**Remember:** mouse to world: `GetScreenToWorld2D(GetMousePosition(), camera)`.
