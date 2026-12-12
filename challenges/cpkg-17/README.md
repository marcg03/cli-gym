# Answer: A script that needs a program at runtime

```nix
nativeBuildInputs = [ pkgs.makeWrapper ];
installPhase = ''
  install -Dm755 pretty.sh $out/bin/pretty
  wrapProgram $out/bin/pretty --prefix PATH : ${pkgs.lib.makeBinPath [ pkgs.jq ]}
'';
```

- `wrapProgram` replaces the program with a small script that sets the
  environment (`--prefix`, `--set`) and runs the original (renamed
  `.pretty-wrapped`). The store path of jq in the wrapper makes jq a
  runtime dependency.
- Alternatives: substitute the full path `${jq}/bin/jq` into the
  script, or `writeShellApplication { runtimeInputs = [ jq ]; }`.

**Remember:** runtime programs → `wrapProgram --prefix PATH`.
