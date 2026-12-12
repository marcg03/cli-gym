{ config, lib, ... }:
{
  imports = lib.optional config.monitoring.enable ./monitoring.nix;
  monitoring.enable = true;
}
