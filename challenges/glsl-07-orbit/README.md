# Answer: Move a shape in a circle

```glsl
vec2 center = vec2(0.5) + 0.3 * vec2(cos(time), sin(time));
finalColor = vec4(vec3(distance(uv, center) < 0.1 ? 1.0 : 0.0), 1.0);
```

- `vec2(cos(a), sin(a))` is the point at angle a on a circle of radius 1,
  counterclockwise from the right. Scale it by the radius and add the center.
- An angle that grows with `time` turns at one radian per second;
  `time * 2.0` turns twice as fast.
- The shader does not move anything: every frame it draws the disc where it
  should be at that moment.

**Remember:** `center + r * vec2(cos(t), sin(t))` goes around in a circle.
