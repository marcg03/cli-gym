cat > answer.nix <<'EOF'
let port = 1; d = import ./data.nix; in d.port
EOF
