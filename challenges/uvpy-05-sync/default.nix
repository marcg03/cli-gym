{
  title = "Clean up a hand-modified environment";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  tools = p: [ (import ../../lib/uv.nix p) p.python3 ];
}
