{
  title = "Limit a whole tmux session, with every pane you open in it";
  difficulty = "hard";
  prereqs = [ "tmux" ];
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  tools = p: [ p.tmux ];
  machine = import ../../lib/limit-drill.nix { };
}
