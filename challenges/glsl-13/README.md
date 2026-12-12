# Answer: Turn a picture gray

```glsl
float gray = dot(color.rgb, vec3(0.299, 0.587, 0.114));
finalColor = vec4(vec3(gray), color.a);
```

- `dot(a, b)` multiplies component by component and adds it all up: a
  weighted sum in one call.
- The weights are how bright each channel looks to the eye; green counts most.
- Keep the alpha of the original: `color.a`.

**Remember:** `dot(color.rgb, weights)` is a weighted sum.
