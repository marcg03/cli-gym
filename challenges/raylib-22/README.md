# Answer: Stay inside with Clamp

```c
p.x = Clamp(p.x, 0, 400 - 50);
p.y = Clamp(p.y, 0, 300 - 50);
```

- `Clamp(value, min, max)`: argument order is value first.
- The limit for the top left corner is the window size minus the square's
  size. `Vector2Clamp(v, min, max)` does both axes at once.

**Remember:** `Clamp(value, min, max)`; max = window size minus object size.
