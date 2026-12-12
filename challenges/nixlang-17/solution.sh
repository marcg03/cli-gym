cat > answer.nix <<'EOF'
builtins.mapAttrs (name: svc: svc.port + 1000) (import ./data.nix)
EOF
