{
  title = "Choose the pager for man";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  tools = p: [ (import ../../lib/docs.nix p) ];
}
