let pkgs = import <nixpkgs> { }; in
pkgs.stdenv.mkDerivation {
  pname = "echo";
  version = "1.0";
  src = ./src;
  buildPhase = "$CC -Wformat echo.c -o echo";
  installPhase = "install -Dm755 echo $out/bin/echo";
}
