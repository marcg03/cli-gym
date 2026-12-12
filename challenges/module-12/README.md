# Answer: Import a module with an argument

```nix
imports = [
  (import ./zsh.nix "marcg")
];
```

- `zsh.nix` is a function that returns a module. `import` loads the function,
  applying it to `"marcg"` returns the module; the parentheses matter inside a list.
- Listing `./zsh.nix` alone would hand the module system the outer function, and
  it fails trying to call it with module arguments.

**Remember:** `(import ./file.nix arg)` in `imports`.
