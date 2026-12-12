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
  src = derivation {
    name = "src-1.0.tar";
    system = builtins.currentSystem;
    builder = "/bin/sh";
    args = [ "-c" "echo 'pretend this is a tarball' > $out" ];
    outputHashMode = "flat";
    outputHashAlgo = "sha256";
    outputHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
  };
}
