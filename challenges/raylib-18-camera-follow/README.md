# Answer: Follow the player with a camera

```c
Camera2D camera = { .offset = { 200, 150 }, .target = player, .rotation = 0, .zoom = 1 };
BeginMode2D(camera);
    // draw the world
EndMode2D();
```

- `target`: the world point to look at (the player). `offset`: where that
  point lands on screen (the window's center). Update `target` every frame.
- `zoom` must be 1 for no zoom: left at 0, nothing shows.
- Draw the HUD after `EndMode2D`, so it stays put.

**Remember:** follow = `target = player`, `offset = screen center`, `zoom = 1`.
