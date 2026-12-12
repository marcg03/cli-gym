{
  title = "Load a flake's dev shell on cd";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ (import ../../lib/direnv.nix p) (import ../../lib/nix.nix p) ];
}
