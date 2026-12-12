{
  title = "Open a window";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  tools = p: [ p.tmux ];
  # A tmux with no config of yours, whose shells have the red (open) prompt.
  open = "tmux -L gym -f /dev/null start-server \\; set -g default-command 'bash --rcfile ${../../lib/open.bashrc}' \\; new-session";
  keys = [ "C-b" "c" "tmux list-windows > windows.txt" "Enter" "C-d" "C-d" ];
}
