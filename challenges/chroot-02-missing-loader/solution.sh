cp --parents $(ldd /srv/jail/bin/hello | grep -o '/nix/store/[^ ]*') /srv/jail
