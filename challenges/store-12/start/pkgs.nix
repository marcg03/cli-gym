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
  icu = pkg "icu-74" { kib = 900; };
  openssl = pkg "openssl-3.0" { kib = 300; };
  curl = pkg "curl-8.4" { kib = 40; deps = [ openssl ]; };
  libxml = pkg "libxml2-2.12" { kib = 60; deps = [ icu ]; };
  app = pkg "app-1.0" { kib = 10; deps = [ curl libxml ]; };
}
