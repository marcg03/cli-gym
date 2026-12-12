{
  title = "Browse through a server with a SOCKS proxy";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  tools = p: [ p.openssh ];
  machine = import ../../lib/ssh-drill.nix;
}
