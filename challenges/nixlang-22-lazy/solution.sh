cat > answer.nix <<'EOF'
builtins.length (import ./data.nix)
EOF
