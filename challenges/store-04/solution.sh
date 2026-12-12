nix why-depends ./result "$(nix path-info -f pkgs.nix openssl)" | sed -n 2p |
  grep -o '/nix/store/[a-z0-9]*-[A-Za-z0-9.+_-]*' > out.txt
