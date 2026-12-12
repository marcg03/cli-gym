# Answer: Use one derivation in another

```nix
args = [ "-c" "read line < ${base}; echo \"$line world\" > $out" ];
```
then `nix-build -A app`.

- `${base}` interpolates the output path, and the string remembers it: Nix
  builds base first and makes it available in app's sandbox. That is all
  a dependency is.
- If the output keeps the path in its contents, it is also a runtime
  dependency (in the closure).

**Remember:** `"${drv}"` = path + dependency.
