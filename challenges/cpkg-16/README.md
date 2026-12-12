# Answer: Package a prebuilt binary

```nix
nativeBuildInputs = [ pkgs.autoPatchelfHook ];
```

- The binary asks for `/lib64/ld-linux-x86-64.so.2`, which NixOS doesn't
  have; that's the "No such file" (`file` shows the interpreter).
- `autoPatchelfHook` rewrites the interpreter and rpath to store paths
  in fixup, looking up libraries in `buildInputs`; by hand:
  `patchelf --set-interpreter`. For a whole FHS app, `buildFHSEnv`; to
  just run such binaries on NixOS, `programs.nix-ld`.

**Remember:** prebuilt binaries → `autoPatchelfHook`.
