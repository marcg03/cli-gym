for a in report summary index stats; do
  nix build -f pkgs.nix $a --rebuild >/dev/null 2>&1 || echo $a
done > out.txt
