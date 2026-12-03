{ stdenvNoCC, lib2 }:
stdenvNoCC.mkDerivation {
  pname = "app";
  version = "1.0";
  buildInputs = [ lib2 ];
  dontUnpack = true;
  installPhase = "touch $out";
}
