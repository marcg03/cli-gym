# Answer: Pixelate

```glsl
finalColor = texture(texture0, floor(fragTexCoord * 16.0) / 16.0);
```

- `floor(uv * n) / n` snaps the UV to an n by n grid: every pixel in a cell
  reads the same spot.
- Add `0.5 / n` to read the cell's center instead of its corner.

**Remember:** pixelate = `floor(uv * n) / n`.
