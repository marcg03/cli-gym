cat > default.nix <<'EOF'
let pkgs = import <nixpkgs> { }; in
pkgs.stdenv.mkDerivation {
  pname = "hello";
  version = "1.0";
  src = ./src;
  makeFlags = [ "PREFIX=$(out)" ];
}
EOF
nix-build >/dev/null 2>&1
