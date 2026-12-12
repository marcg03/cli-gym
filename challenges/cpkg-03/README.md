# Answer: Add to a phase without rewriting it

```nix
postInstall = ''
  install -Dm644 hello.1 $out/share/man/man1/hello.1
'';
```

- Each phase has `pre<Phase>` and `post<Phase>` hooks (`preBuild`,
  `postInstall`, `postFixup`...), run around the default phase, so you
  keep its behavior. Overriding `installPhase` replaces it (and you must
  call `runHook preInstall`/`postInstall` yourself).
- Fixup then gzips man pages: the output has `hello.1.gz`.

**Remember:** add to a phase with `post<Phase>`, don't rewrite it.
