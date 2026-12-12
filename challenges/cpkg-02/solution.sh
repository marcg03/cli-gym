cat > default.nix <<'EOF'
let pkgs = import <nixpkgs> { }; in
pkgs.stdenv.mkDerivation {
  pname = "calc";
  version = "1.0";
  src = ./src;
  buildPhase = ''
    $CC -O2 main.c util.c -o calc
  '';
  installPhase = ''
    mkdir -p $out/bin
    cp calc $out/bin/
  '';
}
EOF
nix-build >/dev/null 2>&1
