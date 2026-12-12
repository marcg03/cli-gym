sed -i 's|builder = "/bin/sh";|builder = "/bin/sh";\n  conf = /srv/gym.conf;|; s|< /srv/gym.conf|< $conf|' build.nix
nix build -f build.nix
