cat > answer.nix <<'EOF'
let lib = import <nixpkgs/lib>; d = import ./data.nix; in lib.recursiveUpdate d.base d.extra
EOF
