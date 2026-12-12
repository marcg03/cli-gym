{
  title = "WebGL 1: write a vertex shader";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/graphics/check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = pkgs: import ../../lib/graphics pkgs ./.;
  display = true;
}
