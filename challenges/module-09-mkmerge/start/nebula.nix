{ lib, config, ... }:
{
  config = lib.mkIf config.isLighthouse {
    listenPort = 4242;
    allowedUDPPorts = [ 4242 ];
  };
}
