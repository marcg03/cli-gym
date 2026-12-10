# GPU simulation with textures (ping-pong)

## no-memory
Why can't a fragment shader keep a simulation's state by itself?
---
Each run of a shader is one fragment, from scratch: no variable survives to
the next fragment or the next frame, and fragments can't talk to each other.
State that lasts must be written to a texture (or buffer) and read back next
frame.

## render-texture
What is a render texture?
---
A framebuffer object (FBO) with a texture as its color attachment: you draw
into it instead of the screen, then use the texture like any other. raylib:
`LoadRenderTexture(w, h)`, `BeginTextureMode` / `EndTextureMode`, `rt.texture`.
Its rows come out bottom first: flip the source height to show it.

## ping-pong
What is ping-pong rendering?
---
Two textures, A and B. Each step reads A and writes B with a full-screen
draw through the step shader; then A and B swap roles. A texture is never
read and written in the same pass, and each step sees the whole previous
state.

## feedback-loop (medium, react)
What happens if a shader samples the texture it is rendering into?
---
A feedback loop: undefined results in OpenGL (some fragments read texels
others already rewrote, caches go stale). It may even look right on one GPU
and break on another. Use two textures and swap. (Texture barriers exist,
`GL_ARB_texture_barrier`, but only for narrow cases.)

## gather (medium)
Why do GPU simulations "gather" instead of "scatter"?
---
A fragment can only write its own pixel, at its own place. So each cell
computes its next value by reading (gathering) its neighbours, never by
pushing values into them (scattering). Scatter needs compute shaders with
SSBOs and atomics, or drawing points at computed positions.

## texel-match (medium)
How does a step shader know which cell it is updating?
---
Draw a quad that covers the target exactly, target size = grid size. Then
`ivec2(gl_FragCoord.xy)` is the texel being written, and
`texelFetch(state, ivec2(gl_FragCoord.xy), 0)` reads the same cell from the
previous state. No filtering, no texture coordinates to get wrong.

## packing (medium)
How do you store a particle's state in a texture?
---
One texel per particle, channels as fields: position in rg, velocity in ba.
More fields go in more textures (several render targets, `layout(location
= n) out`). The particle's index is its texel: `i = y * width + x`.

## formats (medium)
Why does a physics state need float textures, and which ones work on GL 3.3?
---
RGBA8 (raylib's `LoadRenderTexture`) clamps every channel to 0..1 in
steps of 1/255: positions in pixels saturate, small velocities round to 0.
Float formats: `RGBA16F` (half, enough for many sims, half the memory) and
`RGBA32F`; both are render targets on GL 3.3 hardware (Intel HD 4000
included). WebGL 1 needs `OES_texture_float` and `WEBGL_color_buffer_float`.

## blending-off (medium, react)
Particle velocities stored in alpha drift strangely after each step. Why?
---
Alpha blending is still on: the output is mixed with what the target held,
weighted by the new alpha (the velocity). Turn blending off for simulation
passes (raylib: `rlDisableColorBlend()` around the step) so each texel is
written exactly.

## transform-feedback (hard)
What is transform feedback?
---
An OpenGL 3.0 feature that writes a vertex shader's `out` values into a
buffer instead of (or as well as) rasterizing: run each particle as a
vertex, capture its new state, draw from that buffer next frame (ping-pong
of buffers). It allowed GPU particles before compute shaders; OpenGL 4.3
compute shaders with SSBOs replaced it for most uses.
