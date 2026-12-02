# Answer: Bounce off the edges

```c
float x = 20, speed = 180;
while (!WindowShouldClose()) {
    x += speed * GetFrameTime();
    if (x + 20 >= GetScreenWidth()) speed = -180;
    if (x - 20 <= 0) speed = 180;
    ...
    DrawCircle((int)x, 150, 20, BLUE);
```

- Keep a velocity as well as a position: a bounce flips the velocity, the
  position keeps following it.
- The ball touches an edge when its center is one radius away from it.
- Set the direction (`speed = -180`) rather than flip it (`speed = -speed`):
  a ball that goes a little past the edge would flip every frame and stick.

**Remember:** move by velocity, flip the velocity at the edges.
