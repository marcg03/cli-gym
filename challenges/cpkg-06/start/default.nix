let pkgs = import <nixpkgs> { }; in
pkgs.stdenv.mkDerivation {
  pname = "greet";
  version = "1.0";
  src = ./src;
}
