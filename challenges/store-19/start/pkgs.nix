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
  report = pkg "report" { kib = 4; };
  summary = pkg "summary" { kib = 2; deps = [ report ]; };
  index = pkg "index" { kib = 1; };
  stats = derivation {
    name = "stats";
    system = builtins.currentSystem;
    builder = "/bin/sh";
    args = [ "-c" "read up idle < /proc/uptime; echo \"built after $up s\" > $out" ];
  };
}
