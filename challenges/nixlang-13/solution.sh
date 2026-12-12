cat > answer.nix <<'EOF'
map (x: x * 2) (import ./data.nix)
EOF
