let pkgs = import <nixpkgs> { }; in
pkgs.stdenv.mkDerivation {
  pname = "calc";
  version = "1.0";
  src = ./src;
}
