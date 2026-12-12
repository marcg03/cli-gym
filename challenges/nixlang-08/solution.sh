cat > answer.nix <<'EOF'
let d = import ./data.nix; in d.defaults // d.overrides
EOF
