sed -i 's|inputs.motd.url = "path:./motd-src";|inputs.motd = { url = "path:./motd-src"; flake = false; };|' site/flake.nix
