cat > shell.nix <<'EOF'
let pkgs = import <nixpkgs> { }; in
pkgs.mkShell {
  inputsFrom = [ (import ./default.nix) ];
  packages = [ pkgs.gdb ];
}
EOF
