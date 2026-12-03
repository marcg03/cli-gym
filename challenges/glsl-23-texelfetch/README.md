# Answer: Read exact texels

```glsl
ivec2 texel = ivec2(fragTexCoord * vec2(textureSize(texture0, 0)));
finalColor = texelFetch(texture0, texel, 0);
```

- `texelFetch(sampler, ivec2 texel, int lod)` reads one texel by integer
  coordinates: no filtering, no wrapping.
- `textureSize(sampler, lod)` gives the size as `ivec2`.
- Neither exists in GLSL ES 1.00: pass the size as a uniform and sample the
  texel's center with `texture2D`.

**Remember:** `texelFetch(tex, ivec2, 0)` and `textureSize(tex, 0)`: 330 and ES 300 only.
