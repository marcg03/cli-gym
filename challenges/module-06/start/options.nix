{ lib, ... }:
{
  options.timeZone = lib.mkOption { type = lib.types.str; };
}
