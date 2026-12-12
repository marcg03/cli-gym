let pkgs = import <nixpkgs> { }; in
pkgs.stdenv.mkDerivation {
  pname = "zver";
  version = "1.0";
  src = ./src;
  nativeBuildInputs = [ pkgs.pkg-config ];
  buildInputs = [ pkgs.zlib ];
  makeFlags = [ "PREFIX=$(out)" ];
}
