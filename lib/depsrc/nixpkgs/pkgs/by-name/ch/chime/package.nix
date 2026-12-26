{ lib, stdenv, fetchurl }:

stdenv.mkDerivation (finalAttrs: {
  pname = "chime";
  version = "2.3";

  src = fetchurl {
    url = "https://chime.example/releases/chime-${finalAttrs.version}.tar.gz";
  };

  makeFlags = [ "PREFIX=${placeholder "out"}" ];

  meta = {
    description = "Notification sounds that go well with tinyfx effects";
    homepage = "https://chime.example";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
  };
})
