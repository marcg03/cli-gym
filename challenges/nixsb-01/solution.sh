cat > probe.nix <<'END'
builtins.derivation {
  name = "probe";
  system = builtins.currentSystem;
  builder = "/bin/sh";
  args = [ "-c" "for f in /*; do echo $f; done > $out" ];
}
END
nix build -f probe.nix
cp result out.txt
