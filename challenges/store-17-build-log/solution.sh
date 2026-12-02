nix log -f pkgs.nix broken 2>/dev/null | grep '^error:' > out.txt
