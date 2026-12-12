# Run: nix-instantiate --eval --strict eval.nix
let
    lib = import <nixpkgs/lib>;
    pkgs = import <nixpkgs> { };
    host = cfg: (lib.evalModules {
      modules = [ { _module.args.pkgs = pkgs; } ./app.nix cfg ];
    }).config.app.package.pname;
  in
  [ (host { }) (host { app.package = pkgs.cowsay; }) ]
