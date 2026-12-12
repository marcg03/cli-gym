printf '%s\n' 'let lib = import <nixpkgs/lib>;' 'in lib.fix (lib.extends (import ./change.nix) (import ./base.nix))' > answer.nix
