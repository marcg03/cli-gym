let pkgs = import <nixpkgs> { }; in
pkgs.stdenv.mkDerivation {
  pname = "pretty";
  version = "1.0";
  src = ./src;
  installPhase = ''
    install -Dm755 pretty.sh $out/bin/pretty
  '';
}
