cat > answer.nix <<'EOF'
builtins.attrNames (import ./data.nix)
EOF
