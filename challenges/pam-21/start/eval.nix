# Run: nix-instantiate --eval --strict eval.nix
let
  lib = import <nixpkgs/lib>;
  system = import <nixpkgs/nixos/lib/eval-config.nix> { modules = [ ./configuration.nix ]; };
  # The lines of a PAM service file of the system, as [ step control module args ]
  # with the module's store path and NixOS's comments left out.
  stack = name:
    let
      line = l: builtins.match "([a-z]+) (\\[[^]]*]|[a-z]+) ([^ ]*/)?([^ /]+\\.so) ?(.*) # .*" l;
      parse = m: [ (builtins.elemAt m 0) (builtins.elemAt m 1) (builtins.elemAt m 3) (builtins.elemAt m 4) ];
    in map parse (builtins.filter (m: m != null)
      (map line (lib.splitString "\n" system.config.security.pam.services.${name}.text)));
in

let
  auth = map (r: builtins.elemAt r 2) (builtins.filter (r: builtins.head r == "auth") (stack "su"));
  index = m: lib.lists.findFirstIndex (x: x == m) null auth;
in
{
  # pam_wheel is in su's auth step, before the pam_unix line that ends it.
  wheel = index "pam_wheel.so" != null && index "pam_wheel.so" < index "pam_unix.so";
}
