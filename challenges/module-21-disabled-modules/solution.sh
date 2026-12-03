cat > host.nix <<'EOF'
{
  disabledModules = [ ./upstream/motd.nix ];
  imports = [ ./my-motd.nix ];
}
EOF
