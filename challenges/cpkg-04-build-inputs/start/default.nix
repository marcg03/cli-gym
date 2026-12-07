let pkgs = import <nixpkgs> { }; in
pkgs.stdenv.mkDerivation {
  pname = "zver";
  version = "1.0";
  src = ./src;
  buildPhase = "$CC zver.c -lz -o zver";
  installPhase = "mkdir -p $out/bin; cp zver $out/bin/";
}
