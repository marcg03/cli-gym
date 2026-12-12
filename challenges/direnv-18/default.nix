{
  title = "Override a dev shell's input from the registry";
  difficulty = "hard";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ (import ../../lib/direnv.nix p) (import ../../lib/nix.nix p) ];
}
