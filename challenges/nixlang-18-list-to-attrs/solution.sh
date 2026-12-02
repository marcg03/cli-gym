cat > answer.nix <<'EOF'
builtins.listToAttrs (map (n: { name = n; value = "/home/${n}"; }) (import ./data.nix))
EOF
