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

map (r: {
  step = builtins.elemAt r 0;
  control = builtins.elemAt r 1;
  once = lib.hasInfix "type=open_session" (builtins.elemAt r 3);
  script = lib.hasInfix "/etc/su-log" (builtins.elemAt r 3);
}) (builtins.filter (r: builtins.elemAt r 2 == "pam_exec.so") (stack "su"))
