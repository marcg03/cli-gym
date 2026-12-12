{ lib, ... }:
{
  options = {
    isLighthouse = lib.mkOption { type = lib.types.bool; default = false; };
    allowedUDPPorts = lib.mkOption { type = lib.types.listOf lib.types.port; default = [ ]; };
  };
}
