cat > answer.nix <<'EOF'
let lib = import <nixpkgs/lib>; in lib.filterAttrs (n: v: v.enable) (import ./data.nix)
EOF
