# Answer: A test that needs the network

```nix
disabledTests = [ "test_download" ];
```

- `pytestCheckHook` turns `disabledTests` into `-k "not ..."`;
  `disabledTestPaths` skips whole files. nixpkgs often disables tests that
  need network, a display, or exact timing.

**Remember:** `disabledTests = [ "name" ];`, not `doCheck = false`.
