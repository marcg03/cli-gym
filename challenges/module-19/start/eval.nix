# Run: nix-instantiate --eval --strict eval.nix
let lib = import <nixpkgs/lib>;
  in (lib.evalModules {
    modules = [ ./sites.nix { sites.blog = { }; sites.wiki = { }; sites.shop.root = "/data/shop"; } ];
  }).config.sites
