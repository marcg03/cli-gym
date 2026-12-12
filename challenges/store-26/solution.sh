drvs() { nix derivation show -f "$1" app | grep -o '[a-z0-9]\{32\}-[^"]*\.drv' | sort -u; }
old=$(drvs old.nix); new=$(drvs pkgs.nix)
comm -13 <(echo "$old") <(echo "$new") | sed 's/^[a-z0-9]*-//; s/\.drv$//' | grep -v '^app-' > out.txt
