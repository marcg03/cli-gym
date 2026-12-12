let pkgs = import <nixpkgs> { }; in
pkgs.stdenv.mkDerivation {
  pname = "fill";
  version = "1.0";
  src = ./src;
  # The phases here.
}
