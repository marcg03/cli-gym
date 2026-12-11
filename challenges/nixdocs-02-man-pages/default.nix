{
  title = "No page for a C function on NixOS";
  kind = "react";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  # A real NixOS VM where nixos-rebuild works; solved.nix is prebuilt for it.
  rebuild.prebuilt = [ ./solved.nix ];
  # Man pages on, as on a default NixOS (the gym's VMs leave them out).
  machine = { documentation.enable = true; documentation.nixos.enable = false; };
  # The flake self-test can't run nixos-rebuild in its test VM.
  selfTest = false;
}
