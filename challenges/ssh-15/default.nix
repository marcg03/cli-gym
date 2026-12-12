{
  title = "Reach a server-only port through a tunnel";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  tools = p: [ p.openssh ];
  machine = import ../../lib/ssh-drill.nix;
}
