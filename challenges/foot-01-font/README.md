# Answer: Set foot's font

```ini
# ~/.config/foot/foot.ini
[main]
font=monospace:size=12
```

- foot reads `$XDG_CONFIG_HOME/foot/foot.ini`, by default
  `~/.config/foot/foot.ini`. Font names are fontconfig patterns: `name:size=N`,
  several separated by commas as fallbacks.
- `foot --check-config` checks the file without opening a window. Ctrl+plus,
  Ctrl+minus and Ctrl+0 change the size of a running window.

**Remember:** `[main] font=name:size=N` in `~/.config/foot/foot.ini`.
