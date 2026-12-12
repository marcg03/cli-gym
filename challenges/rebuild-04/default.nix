{
  title = "Turn on automatic garbage collection";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  # A real NixOS VM where nixos-rebuild works; solved.nix is prebuilt for it.
  rebuild.prebuilt = [ ./solved.nix ];
  # The flake self-test can't run nixos-rebuild in its test VM.
  selfTest = false;
}
