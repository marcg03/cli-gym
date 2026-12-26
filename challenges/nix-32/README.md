# Answer: Get the source of a library you use

```sh
nix build --inputs-from ./app nixpkgs#tinyfx.src --no-link --print-out-paths > out.txt
```

- `src` is an attribute of every ordinary package: what its build starts from. It is a derivation too, so `nix build` fetches it like any other. Installing the library doesn't: until now the source wasn't on your disk.
- `--inputs-from ./app` makes `nixpkgs` mean the one in `app/flake.lock`. Without it, `nixpkgs` is your registry's, here with tinyfx 1.6: you'd read code you don't run.
- This is the source **before** nixpkgs applies its patches. For the source as it gets compiled, build `srcOnly tinyfx`.
- With `--no-link` nothing protects the path: garbage collection can delete it while you read. Leave it out (or use `-o NAME`) to get a link that keeps it.
- Wrapped programs have no `src` (`firefox`, `neovim`): use `firefox-unwrapped.src`.
- Userspace: all of it is Nix.

**Remember:** `nix build --inputs-from . nixpkgs#PKG.src` = the released source, before patches, at the version your project pins.
