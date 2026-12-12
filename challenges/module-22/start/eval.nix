# Run: nix-instantiate --eval --strict eval.nix
let
    lib = import <nixpkgs/lib>;
    host = cfg: (lib.evalModules { modules = [ <nixpkgs/nixos/modules/misc/assertions.nix> ./app.nix ./rename.nix cfg ]; }).config;
    old = host { app.greeting = "hi from an old config"; };
  in
  {
    message = old.app.message;
    warnings = builtins.length old.warnings;
    new = (host { app.message = "hi"; }).app.message;
  }
