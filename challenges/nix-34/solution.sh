nix build --inputs-from ./app --impure -o tinyfx-src --expr '
  with (builtins.getFlake "nixpkgs").legacyPackages.x86_64-linux;
  srcOnly tinyfx'
