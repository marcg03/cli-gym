# Answer: Swap the ping-pong textures

```c
RenderTexture2D t = src; src = dst; dst = t;   // after each step
```

- A shader can't keep anything between frames, so the state lives in a
  texture. One texture is read, the other written; then they trade places
  (ping-pong), so the next step reads what this one wrote.
- Without the swap every frame computes generation 1 from generation 0
  again into `dst`, and the screen keeps showing `src`, generation 0.
- Swap the structs, not their contents: it costs nothing.

**Remember:** step src to dst, then swap `src` and `dst`.
