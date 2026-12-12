sed -i 's|  modules = \[ ./revision.nix \];|&\n  specialArgs = { inherit self; };|' eval.nix
