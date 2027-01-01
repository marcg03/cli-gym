{
  title = "Find out why a build in tmux ignores its memory limit";
  difficulty = "hard";
  kind = "react";
  prereqs = [ "tmux" ];
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p.tmux ];
  machine = import ../../lib/limit-drill.nix { };
}
