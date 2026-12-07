# Answer: Run the tests during the build

```nix
doCheck = true;
```

- The check phase runs `make check` (or `make test`, `checkTarget`)
  between build and install, and a failing test fails the build. It is
  off by default in plain mkDerivation; `nativeCheckInputs` holds what
  only the tests need.

**Remember:** `doCheck = true;`.
