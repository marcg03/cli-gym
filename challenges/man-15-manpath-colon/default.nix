{
  title = "Your MANPATH hides the system pages";
  kind = "react";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ (import ../../lib/docs.nix p) ];
}
