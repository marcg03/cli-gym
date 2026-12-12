# Run: nix-instantiate --eval --strict eval.nix
let
    lib = import <nixpkgs/lib>;
    run = host: (lib.evalModules { modules = [ ./options.nix host ]; }).config.services;
  in
  {
    on = run ./host.nix;
    off = run { imports = [ ./host.nix ]; monitoring.enable = lib.mkForce false; };
  }
