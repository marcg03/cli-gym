# The solved package: tools put its build inputs in the drill's store.
{ pkgs }:
pkgs.stdenv.mkDerivation {
  pname = "pretty";
  version = "1.0";
  src = ./start/src;
  nativeBuildInputs = [ pkgs.makeWrapper ];
  installPhase = ''
    install -Dm755 pretty.sh $out/bin/pretty
    wrapProgram $out/bin/pretty --prefix PATH : ${pkgs.lib.makeBinPath [ pkgs.jq ]}
  '';
}
