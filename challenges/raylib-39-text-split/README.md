# Answer: Split text

```c
int count = 0;
char **parts = TextSplit(line, ',', &count);
for (int i = 0; i < count; i++) DrawText(parts[i], 20, 20 + 30 * i, 20, DARKGRAY);
```

- `TextSplit(text, delimiter, &count)`: one char as delimiter, at most 128
  parts (`MAX_TEXTSPLIT_COUNT`).
- The parts live in one static buffer that the next call overwrites: copy
  what you keep. Nothing to free.
- The reverse: `TextJoin(parts, count, ", ")`.

**Remember:** `TextSplit(text, ',', &count)`: static result, copy before the next call.
