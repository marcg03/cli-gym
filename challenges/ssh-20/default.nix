{
  title = "Log in with a certificate";
  difficulty = "hard";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  tools = p: [ p.openssh ];
  machine = import ../../lib/ssh-drill.nix;
}
