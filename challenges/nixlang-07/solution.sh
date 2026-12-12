cat > answer.nix <<'EOF'
(import ./data.nix) ? tls
EOF
