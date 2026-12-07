cat > default.nix <<'EOF'
let pkgs = import <nixpkgs> { }; in
pkgs.stdenv.mkDerivation {
  pname = "fill";
  version = "1.0";
  src = ./src;
  hardeningDisable = [ "fortify" ];
  dontStrip = true;
  buildPhase = ''
    $CC -g -O1 -fno-omit-frame-pointer -fsanitize=address,undefined fill.c -o fill
  '';
  installPhase = "install -Dm755 fill $out/bin/fill";
}
EOF
nix-build >/dev/null 2>&1
