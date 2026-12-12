# Answer: Set foot's background color

```ini
[colors-dark]
background=1e1e2e
foreground=cdd6f4
```

- Colors are hex RRGGBB without `#`. `regular0`..`regular7` and
  `bright0`..`bright7` set the 16-color palette, `alpha` the background
  opacity.
- foot 1.26 renamed `[colors]` to `[colors-dark]`, next to `[colors-light]` for
  a light theme; since 1.28 an old `[colors]` section is an error.

**Remember:** `[colors-dark] background=RRGGBB`.
