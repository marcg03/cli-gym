for a in app tools editor; do
  nix path-info --store "file://$PWD/cache" "$(nix eval --raw -f pkgs.nix $a.outPath)" \
    >/dev/null 2>&1 && echo $a || true
done > out.txt
