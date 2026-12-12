# Answer: Let one derivation skip the sandbox

```sh
# in build.nix:  __noChroot = true;
nix build -f build.nix --option sandbox relaxed
```

- `__noChroot = true` asks to build outside the sandbox. With `sandbox = true`
  Nix refuses it; with `sandbox = relaxed` only such derivations (and
  `__impureHostDeps` on macOS) skip it, the rest stay sandboxed.

**Remember:** `__noChroot = true` + `sandbox = relaxed`.
