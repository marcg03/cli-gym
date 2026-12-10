# Answer: Store state in float texels

```c
RenderTexture2D LoadFloatTarget(int w, int h) {
    RenderTexture2D t = { 0 };
    t.id = rlLoadFramebuffer();
    t.texture = (Texture2D){ rlLoadTexture(0, w, h, PIXELFORMAT_UNCOMPRESSED_R32G32B32A32, 1),
                             w, h, 1, PIXELFORMAT_UNCOMPRESSED_R32G32B32A32 };
    rlFramebufferAttach(t.id, t.texture.id, RL_ATTACHMENT_COLOR_CHANNEL0, RL_ATTACHMENT_TEXTURE2D, 0);
    return t;
}
```

- `LoadRenderTexture` makes RGBA8 texels: each channel is clamped to 0..1
  and rounded to 1/255, so positions of 300 pixels become 1, and slow
  velocities round to 0.
- A float target: a framebuffer (`rlLoadFramebuffer`), a texture in
  `PIXELFORMAT_UNCOMPRESSED_R32G32B32A32` (`rlLoadTexture`), attached as
  color 0 (`rlFramebufferAttach`). Half floats (`R16G16B16A16`) save memory.
- Free it with `UnloadRenderTexture` like any other.

**Remember:** physics in a texture needs float texels: `rlLoadFramebuffer` + `rlLoadTexture(..., R32G32B32A32)` + `rlFramebufferAttach`.
