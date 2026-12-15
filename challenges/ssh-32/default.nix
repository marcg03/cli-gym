{
  title = "Run a command on every host in a list";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  tools = p: [ p.openssh ];
  machine = import ../../lib/ssh-drill.nix;
}
