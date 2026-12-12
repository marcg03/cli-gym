sed -i 's|allowedUDPPorts = \[ 4242 \];|allowedUDPPorts = lib.mkIf config.isLighthouse [ 4242 ];|' nebula.nix
