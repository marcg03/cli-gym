# Answer: Don't read the texture you write

```c
RenderTexture2D src = LoadRenderTexture(N, N), dst = LoadRenderTexture(N, N);
... step: read src, draw into dst ...
RenderTexture2D t = src; src = dst; dst = t;
```

- Sampling a texture that is also the framebuffer's target is a feedback
  loop: OpenGL leaves the result undefined, since fragments run in parallel
  and some read texels that others already overwrote.
- Every GPU simulation needs two textures: read one, write the other, swap.

**Remember:** never sample the texture you are drawing into: two textures and a swap.
