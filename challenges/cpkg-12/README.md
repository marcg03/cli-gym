# Answer: Debug info in its own output

```nix
separateDebugInfo = true;
```
then `nix-build -A all` (makes `result` and `result-debug`; plain
`nix-build` builds only `out`).

- Fixup moves the DWARF to `$debug/lib/debug/.build-id/xx/yyyy.debug`,
  keyed by the binary's build ID, and strips the binary. gdb finds it
  through `NIX_DEBUG_INFO_DIRS` (NixOS: `environment.enableDebugInfo`).
- It needs `-g` in the build; the option adds it for you.

**Remember:** `separateDebugInfo = true;` → `debug` output.
