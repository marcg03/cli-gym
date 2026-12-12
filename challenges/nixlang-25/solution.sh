cat > answer.nix <<'EOF'
let lib = import <nixpkgs/lib>; in lib.concatStringsSep " | " (lib.splitString "," (import ./data.nix))
EOF
