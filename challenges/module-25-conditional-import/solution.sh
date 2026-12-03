cat > host.nix <<'EOF'
{ config, lib, ... }:
{
  imports = [ ./monitoring.nix ];
  monitoring.enable = true;
}
EOF
