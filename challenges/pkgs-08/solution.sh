sed -i 's|mkDerivation rec {|mkDerivation (finalAttrs: {|; s|\${version}|${finalAttrs.version}|; s|^}$|})|' tool.nix
