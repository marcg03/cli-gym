{ stdenvNoCC }:
stdenvNoCC.mkDerivation rec {
  pname = "tool";
  version = "1.0";
  url = "https://example.org/tool-${version}.tar.gz";
  dontUnpack = true;
  installPhase = "touch $out";
}
