{ stdenvNoCC, jq, curl }:
stdenvNoCC.mkDerivation {
  pname = "tool";
  version = "1.0";
  buildInputs = [ jq curl ];
  dontUnpack = true;
  installPhase = "touch $out";
}
