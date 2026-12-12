# Answer: A missing Python dependency

```nix
dependencies = [ pkgs.python3Packages.requests ];
```

- `dependencies` (formerly `propagatedBuildInputs`) are what the package
  imports at runtime: they go on its Python path and on that of whatever
  uses it. `build-system` is only for building the wheel.
- The runtime-deps check compares them with pyproject.toml, so a missing
  one fails the build instead of a ModuleNotFoundError later.

**Remember:** runtime imports → `dependencies`.
