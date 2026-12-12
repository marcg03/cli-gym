# Answer: Pass an extra argument to every module

```nix
lib.evalModules {
  modules = [ ./revision.nix ];
  specialArgs = { inherit self; };
}
```

- Modules get `lib`, `config`, `options` and `pkgs` (in NixOS) for free.
  Anything else, such as a flake's `self` or `inputs`, comes from `specialArgs`;
  `lib.nixosSystem` takes it the same way.
- "attribute 'self' missing" (or 'inputs') in a module means it was not passed.
  home-manager modules need it again, through `home-manager.extraSpecialArgs`.

**Remember:** `specialArgs = { inherit self inputs; };`
