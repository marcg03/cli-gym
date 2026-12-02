# Answer: See through a color

```c
DrawCircle(230, 150, 60, Fade(BLUE, 0.5f));
```

- `Fade(color, alpha)` returns the color with alpha from 0.0 (invisible) to
  1.0 (opaque). `ColorAlpha` is the same.
- Blending is on by default: what is drawn later goes over what is already
  there, mixed by its alpha. So the order of drawing matters.
- `(Color){ 0, 121, 241, 128 }` is the same blue at about half alpha.

**Remember:** `Fade(color, 0.5f)` for half transparent; draw it last.
