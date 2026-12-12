# Answer: Give a derivation a second output

```nix
outputs = [ "out" "doc" ];
args = [ "-c" "echo tool > $out; echo 'see man tool' > $doc" ];
```
then `nix-build -A all` (makes `result` and `result-doc`; plain
`nix-build` builds only `out`, `nix build -f . '^*'` all of them).

- Each output is its own store path, in `$out`, `$doc`...; users depend
  on only what they need (`openssl.dev`, `lib.getBin`). nixpkgs splits
  `out`, `dev`, `lib`, `doc`, `man`, `debug`.
- `nix build nixpkgs#openssl^dev` picks outputs on the command line.

**Remember:** `outputs = [ "out" "doc" ];` → `$doc`.
