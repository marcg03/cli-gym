cat > default.nix <<'EOF'
let pkgs = import <nixpkgs> { }; in
pkgs.python3Packages.buildPythonApplication {
  pname = "greet";
  version = "1.0";
  src = ./src;
  pyproject = true;
  build-system = [ pkgs.python3Packages.setuptools ];
}
EOF
nix-build >/dev/null 2>&1
