# Answer: A build that fails only in Nix

```nix
hardeningDisable = [ "format" ];
```

- The stdenv's compiler wrapper adds hardening flags to every build:
  `format` (-Wformat -Werror=format-security), `fortify`
  (-D_FORTIFY_SOURCE), `stackprotector`, `pic`, `relro`, `bindnow`...
  `hardeningDisable` drops some (`[ "all" ]` drops all).
- The real fix is the code: `printf("%s", msg)`. `NIX_HARDENING_ENABLE`
  shows what is on.

**Remember:** errors only in Nix? hardening flags → `hardeningDisable`.
