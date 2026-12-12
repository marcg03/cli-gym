{ lib, ... }:
{
  options = {
    isLighthouse = lib.mkOption { type = lib.types.bool; default = false; };
    listenPort = lib.mkOption { type = lib.types.port; default = 0; };
    lighthouses = lib.mkOption { type = lib.types.listOf lib.types.str; default = [ ]; };
    allowedUDPPorts = lib.mkOption { type = lib.types.listOf lib.types.port; default = [ ]; };
  };
}
