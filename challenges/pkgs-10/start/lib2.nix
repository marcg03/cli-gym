{ stdenvNoCC }:
stdenvNoCC.mkDerivation {
  pname = "lib2";
  version = "0.1";
  dontUnpack = true;
  installPhase = "touch $out";
}
