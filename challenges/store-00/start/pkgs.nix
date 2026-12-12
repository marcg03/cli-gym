# Small stand-in packages: each one is a single file that names the packages it
# needs, so Nix records them as its runtime dependencies.
let
  pkg = name: { deps ? [ ] }: derivation {
    inherit name;
    system = builtins.currentSystem;
    builder = "/bin/sh";
    args = [ "-c" ''echo "needs: ${toString deps}" > $out'' ];
  };
in
rec {
  zlib = pkg "zlib-1.3" { };
  zlib-ng = pkg "zlib-ng-2.1" { };
  zlib-compat = pkg "zlib-1.2" { };
  curl = pkg "curl-8.4" { deps = [ zlib ]; };
  app = pkg "app-1.0" { deps = [ curl zlib-ng zlib-compat ]; };
}
