cat > answer.nix <<'EOF'
map (u: u.name) (builtins.filter (u: u.admin) (import ./data.nix))
EOF
