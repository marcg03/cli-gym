sed -i 's|lighthouses = \[ "10.200.0.1" \];|lighthouses = lib.optionals (!isLighthouse) [ "10.200.0.1" ];|' nebula.nix
