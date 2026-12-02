# Answer: Catch an evaluation error

```nix
builtins.filter (n: (builtins.tryEval d.${n}).success) (builtins.attrNames d)
```

- `tryEval e` returns `{ success; value; }` and catches `throw` and `assert`, not
  other errors. `d.${n}` reads an attribute by a computed name.

**Remember:** `builtins.tryEval`, `set.${name}`.
