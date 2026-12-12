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
  compiler = pkg "compiler-13" { kib = 600; };
  app = derivation {
    name = "app-1.0";
    system = builtins.currentSystem;
    builder = "/bin/sh";
    # The compiler is only used to build app: its output doesn't refer to it.
    CC = compiler;
    args = [ "-c" "echo 'built with a compiler' > $out" ];
  };
}
