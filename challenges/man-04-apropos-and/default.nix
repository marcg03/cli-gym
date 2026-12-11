{
  title = "Search descriptions for two words";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  tools = p: [ (import ../../lib/docs.nix p) ];
}
