cat > answer.nix <<'EOF'
"workers: ${toString (import ./data.nix).workers}"
EOF
