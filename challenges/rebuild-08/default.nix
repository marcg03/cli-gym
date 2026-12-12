{
  title = "Switch to an older generation";
  difficulty = "hard";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  # A real NixOS VM: generations 1 and 2 are gen1.nix and gen2.nix, 3 is the start config.
  rebuild.generations = [ ./gen1.nix ./gen2.nix ];
  # The flake self-test can't run nixos-rebuild in its test VM.
  selfTest = false;
}
