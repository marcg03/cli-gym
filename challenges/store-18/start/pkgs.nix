# Small stand-in packages: each one is a single file of the given size (KiB) that
# names the packages it needs, so Nix records them as its runtime dependencies.
let
  pkg = name: { kib ? 1, deps ? [ ] }: derivation {
    inherit name;
    system = builtins.currentSystem;
    builder = "/bin/sh";
    args = [ "-c" ''
      k=0123456789abcdef; i=0
      while [ $i -lt 6 ]; do k=$k$k; i=$((i+1)); done
      { echo "needs: ${toString deps}"; n=0
        while [ $n -lt ${toString kib} ]; do printf %s "$k"; n=$((n+1)); done; } > $out
    '' ];
  };
in
rec {
  openssl = pkg "openssl-3.0" { kib = 300; };
  zlib = pkg "zlib-1.3" { kib = 80; };
  curl = pkg "curl-8.4" { kib = 40; deps = [ openssl zlib ]; };
  libpng = pkg "libpng-1.6" { kib = 30; deps = [ zlib ]; };
  app = pkg "app-1.0" { kib = 5; deps = [ curl libpng ]; };

  broken = derivation {
    name = "broken-1.0";
    system = builtins.currentSystem;
    builder = "/bin/sh";
    args = [ "-c" ''
      echo "checking for a C compiler... yes"
      echo "checking for a C compiler... yes" > config.log
      echo "checking for libfoo... no (looked in /usr/lib /opt/foo/lib)" >> config.log
      echo "checking for libfoo... no"
      echo "error: a required library is missing, see config.log"
      exit 1
    '' ];
  };
}
