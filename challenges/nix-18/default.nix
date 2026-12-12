{
  title = "See a setting as Nix uses it";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  tools = p: [ (import ../../lib/nix.nix p) ];
}
