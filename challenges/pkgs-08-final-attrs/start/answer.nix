let pkgs = import <nixpkgs> { }; in (pkgs.callPackage ./tool.nix { }).overrideAttrs { version = "2.0"; }
