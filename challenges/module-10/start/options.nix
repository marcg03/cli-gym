{ lib, ... }:
{
  options.substituters = lib.mkOption { type = lib.types.listOf lib.types.str; default = [ ]; };
}
