# Answer: Zoom with a camera

```c
Camera2D camera = { .offset = { 200, 150 }, .target = { 200, 150 }, .rotation = 0, .zoom = 2 };
...
BeginMode2D(camera);
    // draw the world here
EndMode2D();
```

- `target` is the point of the world the camera looks at; `offset` is where
  that point lands on screen. Same values here, so the center stays put.
- Everything between `BeginMode2D` and `EndMode2D` goes through the camera;
  draw the HUD (score, text that shouldn't zoom) after `EndMode2D`.
- Leave `zoom` at 0 and nothing shows: set it to 1 for no zoom.

**Remember:** `Camera2D` with target, offset and zoom; draw between `BeginMode2D` and `EndMode2D`.
