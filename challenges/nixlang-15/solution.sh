cat > answer.nix <<'EOF'
builtins.foldl' (acc: x: acc + x) 0 (import ./data.nix)
EOF
