cat > answer.nix <<'EOF'
let d = import ./data.nix; in builtins.filter (n: (builtins.tryEval d.${n}).success) (builtins.attrNames d)
EOF
