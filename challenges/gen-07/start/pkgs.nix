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
  ff119 = pkg "firefox-119" { kib = 800; };
  ff120 = pkg "firefox-120" { kib = 800; };
  ff121 = pkg "firefox-121" { kib = 800; };
  curl84 = pkg "curl-8.4" { kib = 40; };
  curl85 = pkg "curl-8.5" { kib = 40; };
  htop = pkg "htop-3.3" { kib = 20; };
  # The four generations of the profile, oldest first.
  gen1 = pkg "system-1" { deps = [ ff119 curl84 ]; };
  gen2 = pkg "system-2" { deps = [ ff120 curl84 ]; };
  gen3 = pkg "system-3" { deps = [ ff120 curl85 htop ]; };
  gen4 = pkg "system-4" { deps = [ ff121 curl85 htop ]; };
}
