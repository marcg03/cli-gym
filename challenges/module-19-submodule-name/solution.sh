cat > sites.nix <<'EOF'
{ lib, ... }:
{
  options.sites = lib.mkOption {
    type = lib.types.attrsOf (lib.types.submodule ({ name, ... }: {
      options.root = lib.mkOption { type = lib.types.str; default = "/srv/${name}"; };
    }));
    default = { };
  };
}
EOF
