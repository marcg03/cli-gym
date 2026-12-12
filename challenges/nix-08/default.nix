{
  title = "Read a package's description";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  tools = p: [ (import ../../lib/nix.nix p) ];
}
