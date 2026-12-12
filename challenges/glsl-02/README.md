# Answer: Fade across the window

```glsl
finalColor = vec4(gl_FragCoord.x / resolution.x, 0.0, 0.0, 1.0);
```

- `gl_FragCoord.xy` is the position of the pixel being drawn, in pixels.
- Dividing by the window size gives 0.0 to 1.0 across it, the usual way to
  make a shader independent of resolution.
- In OpenGL, y = 0 is the bottom edge, not the top.

**Remember:** `gl_FragCoord.xy / resolution` is the pixel's position from 0 to 1.
