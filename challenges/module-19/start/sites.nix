{ lib, ... }:
{
  options.sites = lib.mkOption {
    type = lib.types.attrsOf (lib.types.submodule {
      options.root = lib.mkOption { type = lib.types.str; };
    });
    default = { };
  };
}
