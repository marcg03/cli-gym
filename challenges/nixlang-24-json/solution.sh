cat > answer.nix <<'EOF'
(builtins.fromJSON (import ./data.nix)).version
EOF
