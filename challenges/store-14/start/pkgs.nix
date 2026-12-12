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
  cache-1 = pkg "cache-1" { kib = 1024; };
  cache-2 = pkg "cache-2" { kib = 1024; };
  cache-3 = pkg "cache-3" { kib = 1024; };
  cache-4 = pkg "cache-4" { kib = 1024; };
  cache-5 = pkg "cache-5" { kib = 1024; };
  cache-6 = pkg "cache-6" { kib = 1024; };
  app = pkg "app-1.0" { kib = 10; };
}
