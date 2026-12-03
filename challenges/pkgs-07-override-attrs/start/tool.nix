{ stdenvNoCC }:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "tool";
  version = "1.0";
  url = "https://example.org/tool-${finalAttrs.version}.tar.gz";
  dontUnpack = true;
  installPhase = "touch $out";
})
