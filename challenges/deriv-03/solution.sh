sed -i 's|args = \[ "-c" "echo TODO > $out" \];|args = [ "-c" "read line < ${base}; echo \\"$line world\\" > $out" ];|' default.nix
nix-build -A app >/dev/null 2>&1
