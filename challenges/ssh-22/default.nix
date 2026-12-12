{
  title = "Copy files over a non-default port";
  difficulty = "easy";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ p.openssh ];
  machine = import ../../lib/ssh-drill.nix;
}
