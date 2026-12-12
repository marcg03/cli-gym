# Answer: expected a set but found a function

```sh
nix eval --raw --impure --expr '(import <nixpkgs> { }).hello.version' > out.txt
```

- nixpkgs' `default.nix` is a function (`{ system ? ..., config ? {},
  overlays ? [] }: ...`). `import` only loads the file, so in Nix code
  you call it yourself: `import <nixpkgs> { }`.
- `nix eval -f '<nixpkgs>' hello.version` works because the CLI calls a
  file's top-level function for you to follow the attribute path; Nix code
  never does.

**Remember:** in code, `import <nixpkgs> { }`; only the CLI auto-calls.
