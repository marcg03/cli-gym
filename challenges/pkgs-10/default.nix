{
  title = "Make your own package set";
  difficulty = "hard";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/nix-check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ (import ../../lib/nix.nix p) ];
}
