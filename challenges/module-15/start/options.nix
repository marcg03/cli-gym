{ lib, ... }:
{
  options.xandikos = {
    address = lib.mkOption { type = lib.types.str; };
    port = lib.mkOption { type = lib.types.port; };
  };
}
