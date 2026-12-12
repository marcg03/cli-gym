# Answer: A debug build that fails on -O0

```nix
hardeningDisable = [ "fortify" ];
```

- The `fortify` hardening adds `-D_FORTIFY_SOURCE`, which only works with
  optimization, so -O0 builds (and sanitizer builds) turn it off.

**Remember:** -O0 or sanitizers → `hardeningDisable = [ "fortify" ]`.
