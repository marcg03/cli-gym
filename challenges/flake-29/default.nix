{
  title = "A flake.nix that Nix refuses to read";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ (import ../../lib/nix.nix p) ];
}
