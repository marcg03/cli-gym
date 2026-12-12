{ lib, ... }:
{
  options.shells = lib.mkOption { type = lib.types.attrsOf lib.types.str; default = { }; };
}
