# Answer: Write text

```c
DrawText("Hello, raylib", 20, 20, 30, DARKGRAY);
```

- `DrawText(text, x, y, fontSize, color)` uses raylib's built-in font; the size
  is the height in pixels.
- `TextFormat("Score: %d", score)` builds the text printf-style, for numbers.
- `MeasureText(text, fontSize)` gives the width, to center or right-align it.

**Remember:** `DrawText(text, x, y, size, color)`.
