for a in report summary index stats; do
  nix-build pkgs.nix -A $a --check >/dev/null 2>&1 || echo $a
done > out.txt
