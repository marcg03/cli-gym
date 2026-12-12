cat > sites.nix <<'NIX'
{ lib, ... }:
{
  options.sites = lib.mkOption {
    type = lib.types.attrsOf (lib.types.submodule {
      options = {
        root = lib.mkOption { type = lib.types.str; };
        forceSSL = lib.mkOption { type = lib.types.bool; default = true; };
      };
    });
    default = { };
  };
}
NIX
