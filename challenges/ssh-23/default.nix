{
  title = "Sync over ssh on another port";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ p.openssh p.rsync ];
  machine = import ../../lib/ssh-drill.nix;
}
