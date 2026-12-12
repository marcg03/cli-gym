# Run: nix-instantiate --eval --strict eval.nix
let lib = import <nixpkgs/lib>;
  in (lib.evalModules {
    modules = [ ./upstream/motd.nix ./upstream/issue.nix ./host.nix ];
  }).config.issue
