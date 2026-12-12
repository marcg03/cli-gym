# Answer: Follow smoothly with Lerp

```c
x = Lerp(x, GetMouseX(), 0.1f);
```

- `Lerp(start, end, amount)` = `start + amount * (end - start)`: 0 gives
  start, 1 gives end.
- Lerping toward the target every frame eases out: fast when far, slow when
  near. (It depends on the frame rate; fine at a fixed `SetTargetFPS`.)
- Vectors and colors have their own: `Vector2Lerp`, `Vector3Lerp`, `ColorLerp`.

**Remember:** `x = Lerp(x, target, 0.1f)` each frame eases toward target.
