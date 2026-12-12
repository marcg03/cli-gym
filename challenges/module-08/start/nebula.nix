{ lib, config, ... }:
{
  config = if config.isLighthouse then { allowedUDPPorts = [ 4242 ]; } else { };
}
