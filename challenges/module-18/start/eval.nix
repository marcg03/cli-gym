# Run: nix-instantiate --eval --strict eval.nix
let
    lib = import <nixpkgs/lib>;
    pkgs = import <nixpkgs> { };
    host = settings: (lib.evalModules {
      modules = [ { _module.args.pkgs = pkgs; } ./app.nix { app.settings = settings; } ];
    }).config.app.settings;
  in
  {
    plain = host { };
    custom = host { log.level = "debug"; workers = 4; port = 9000; };
  }
