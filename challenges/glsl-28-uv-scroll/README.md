# Answer: Scroll a texture

```glsl
finalColor = texture(texture0, fragTexCoord + vec2(time * 0.25, 0.0));
```

- Adding to the UV moves the lookup, so the picture moves the opposite way:
  + u flows left. Water, conveyor belts, clouds.
- It wraps because the texture repeats (raylib's default wrap). With
  clamp, wrap by hand: `fract(uv + offset)`.

**Remember:** scroll = `texture(tex, uv + vec2(speed * time, 0.0))`; adding moves the picture back.
