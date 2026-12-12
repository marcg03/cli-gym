# Answer: Turn the view with a camera

```c
Camera2D camera = { .offset = { 200, 150 }, .target = { 200, 150 }, .rotation = 30, .zoom = 1 };
```

- `rotation` is in degrees, clockwise, around `offset`: the point of the
  screen where `target` lands. Same target and offset, so it turns around
  the window's center.
- Like `zoom`, it changes only what is drawn between `BeginMode2D` and
  `EndMode2D`; `GetScreenToWorld2D` takes it into account.

**Remember:** `Camera2D.rotation` is degrees, clockwise, around `offset`.
