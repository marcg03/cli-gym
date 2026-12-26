{ lib, stdenv, fetchFromGitHub }:

stdenv.mkDerivation (finalAttrs: {
  pname = "tinyfx";
  version = "@VERSION@";

  src = fetchFromGitHub {
    owner = "tinyfx";
    repo = "tinyfx";
    tag = finalAttrs.version;
  };

  patches = [
    ./0001-install.patch
    ./0002-games.patch
  ];

  postPatch = ''
    substituteInPlace src/presets.c \
      --replace-fail /usr/share/tinyfx /run/current-system/sw/share/tinyfx
  '';

  makeFlags = [ "PREFIX=${placeholder "out"}" ];

  meta = {
    description = "Small particle effects library";
    homepage = "https://tinyfx.example";
    license = lib.licenses.zlib;
    platforms = lib.platforms.linux;
  };
})
