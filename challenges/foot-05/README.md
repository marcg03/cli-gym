# Answer: Set foot's cursor

```ini
[cursor]
style=beam
blink=yes
```

- `style` is `block`, `beam` or `underline`. Programs can still change it with
  the `ESC[N q` sequence, as editors do in insert mode.

**Remember:** `[cursor] style=beam blink=yes`.
