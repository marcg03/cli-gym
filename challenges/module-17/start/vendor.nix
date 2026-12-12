{ lib, ... }:
{
  options.port = lib.mkOption { type = lib.types.port; };
  config.port = lib.mkForce 8080;
}
