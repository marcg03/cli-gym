# Run: nix-instantiate --eval --strict eval.nix
let
    lib = import <nixpkgs/lib>;
    # How many assertions fail for each host.
    failed = ssh: let c = (lib.evalModules { modules = [ <nixpkgs/nixos/modules/misc/assertions.nix> ./ssh.nix { inherit ssh; } ]; }).config;
      in builtins.length (lib.filter (a: !a.assertion) c.assertions);
  in
  [
    (failed { })
    (failed { passwordLogin = true; })
    (failed { passwordLogin = true; port = 2222; })
    (failed { port = 2222; })
  ]
