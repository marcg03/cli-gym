sed -i 's|  imports = \[|&\n    (import ./zsh.nix "marcg")|' host.nix
