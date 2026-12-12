let pkgs = import <nixpkgs> { }; in
pkgs.stdenv.mkDerivation {
  pname = "motd";
  version = "1.0";
  src = ./src;
  buildPhase = "$CC motd.c -o motd";
  installPhase = "install -Dm755 motd $out/bin/motd; install -Dm644 message.txt $out/share/motd/message.txt";
}
