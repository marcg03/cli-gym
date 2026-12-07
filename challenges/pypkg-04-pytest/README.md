# Answer: Run pytest during the build

```nix
nativeCheckInputs = [ pkgs.python3Packages.pytestCheckHook ];
```

- Python builders run tests in `installCheckPhase`, against the installed
  package; `pytestCheckHook` makes that run pytest. `nativeCheckInputs`
  are only for tests, not runtime.
- `doCheck = false;` skips them; `pytestFlags`, `enabledTestPaths` tune them.

**Remember:** `nativeCheckInputs = [ pytestCheckHook ];`.
