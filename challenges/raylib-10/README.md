# Answer: Count clicks

```c
if (IsMouseButtonPressed(MOUSE_BUTTON_LEFT)) clicks++;
```

- `IsMouseButtonPressed` is true only on the frame the button goes down;
  `IsMouseButtonDown` would count every frame it is held.
- The buttons are `MOUSE_BUTTON_LEFT`, `MOUSE_BUTTON_RIGHT` and
  `MOUSE_BUTTON_MIDDLE`.
- To click on something, test the position too:
  `CheckCollisionPointRec(GetMousePosition(), rect)`.

**Remember:** `IsMouseButtonPressed(MOUSE_BUTTON_LEFT)` fires once per click.
