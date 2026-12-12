cat > rename.nix <<'EOF'
{ lib, ... }:
{
  imports = [ (lib.mkRenamedOptionModule [ "app" "greeting" ] [ "app" "message" ]) ];
}
EOF
