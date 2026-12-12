{
  title = "Read a page that isn't installed";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ (import ../../lib/docs.nix p) ];
}
