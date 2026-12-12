{
  title = "Unknown terminal type";
  kind = "react";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p.ncurses ];
  env = { TERM = "xterm-kitty"; };
}
