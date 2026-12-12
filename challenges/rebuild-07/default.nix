{
  title = "Go back to the previous generation";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  # A real NixOS VM: generation 1 is good.nix, generation 2 the running start config.
  rebuild.generations = [ ./good.nix ];
  # The flake self-test can't run nixos-rebuild in its test VM.
  selfTest = false;
}
