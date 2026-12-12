# Answer: Wrap a picture on a sphere

```glsl
vec2 uv = vec2(atan(n.x, n.z) / (2.0 * PI) + 0.5, 0.5 - asin(n.y) / PI);
```

- Longitude `atan(x, z)` runs -PI to PI: divide by 2 PI, add 0.5.
  Latitude `asin(y)` runs -PI/2 to PI/2: divide by PI and shift by 0.5.
  raylib's v grows downward (top row first), hence `0.5 - ...`; with
  OpenGL's bottom-up v it is `asin(y) / PI + 0.5`.
- GLSL's two-argument `atan(y, x)` is C's `atan2`. Define PI yourself.
- Where u jumps from 1 to 0 (the back), mipmapping shows a seam.

**Remember:** equirect uv = `(atan(n.x, n.z) / 2PI + 0.5, asin(n.y) / PI + 0.5)`, v flipped when it grows downward.
