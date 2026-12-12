let pkgs = import <nixpkgs> { }; in
pkgs.stdenv.mkDerivation {
  pname = "square";
  version = "1.0";
  src = ./src;
  buildPhase = "$CC -g -O0 -Werror square.c -o square";
  installPhase = "install -Dm755 square $out/bin/square";
}
