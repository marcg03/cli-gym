# Answer: Rebind a foot key

```ini
[key-bindings]
spawn-terminal=Control+Shift+t
```

- Each action takes one or more key combinations, separated by spaces;
  setting it replaces the default (here Ctrl+Shift+N). `none` unbinds it.
- foot refuses a combination already bound to another action.

**Remember:** `[key-bindings] action=Control+Shift+key`.
