{ lib, ... }:
{
  options.timers = lib.mkOption { type = lib.types.listOf lib.types.str; default = [ ]; };
}
