cat > answer.nix <<'EOF'
let f = { name, ... }: (import <nixpkgs/lib>).toUpper name; in f (import ./data.nix)
EOF
