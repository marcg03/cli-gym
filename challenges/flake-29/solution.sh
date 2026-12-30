sed -i -e '1,3d' -e 's/^  outputs = { self }: {/  outputs = { self }: let version = "3.2"; in {/' site/flake.nix
