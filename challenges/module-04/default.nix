{
  title = "Options and config in one module";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/nix-check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ (import ../../lib/nix.nix p) ];
}
