{ lib, ... }:
{
  options.monitoring.enable = lib.mkEnableOption "monitoring";
  options.services = lib.mkOption { type = lib.types.listOf lib.types.str; default = [ ]; };
}
