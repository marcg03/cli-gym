{ lib, ... }:
{
  options.allowUnfreeList = lib.mkOption {
    type = lib.types.listOf lib.types.str;
    default = [ ];
  };
}
