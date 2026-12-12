cat > app.nix <<'EOF'
{ lib, pkgs, ... }:
{
  options.app.settings = lib.mkOption {
    type = lib.types.submodule {
      freeformType = (pkgs.formats.json { }).type;
      options.port = lib.mkOption { type = lib.types.port; default = 8080; };
    };
    default = { };
  };
}
EOF
