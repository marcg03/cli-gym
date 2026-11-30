sed -i 's|config = if config.isLighthouse then { allowedUDPPorts = \[ 4242 \]; } else { };|config = lib.mkIf config.isLighthouse { allowedUDPPorts = [ 4242 ]; };|' nebula.nix
