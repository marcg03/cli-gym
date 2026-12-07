let pkgs = import <nixpkgs> { }; in
pkgs.stdenv.mkDerivation {
  pname = "tool";
  version = "3.1";
  src = ./src;
  dontBuild = true;
  installPhase = "install -Dm755 tool $out/bin/tool";
}
