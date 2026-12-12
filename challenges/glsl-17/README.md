# Answer: WebGL 1: sample with texture2D

```glsl
gl_FragColor = texture2D(texture0, fragTexCoord);
```

- GLSL ES 1.00 names the lookup after the sampler type: `texture2D` for a
  `sampler2D`, `textureCube` for a `samplerCube`.
- 330 and ES 300 have one overloaded `texture()` for every sampler type.
- Porting down: `texture(` becomes `texture2D(`; porting up, the reverse.

**Remember:** WebGL 1 `texture2D(s, uv)`, 330 `texture(s, uv)`.
