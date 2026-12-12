# Answer: Keep particles in a texture

```glsl
vec2 pos = state.rg;
vec2 vel = state.ba;
...
finalColor = vec4(pos, vel);
```

- Particle state packs into one RGBA texel: xy in rg, velocity in ba. A
  second texture (or more channels) holds the rest: color, age, mass.
- The fragment writes all four channels of its own texel, so the next step
  finds the particle where it left it. Blending must be off, or alpha
  (here vel.y) mixes old and new.
- Positions in pixels need a float texture: 8-bit channels hold only 0 to 1.

**Remember:** unpack `state.rg` / `state.ba`, step, write `vec4(pos, vel)`.
