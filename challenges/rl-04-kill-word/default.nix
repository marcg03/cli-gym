{
  title = "Delete the word before the cursor";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  start = ./start;
  tools = p: [ p.bashInteractive ];
  open = "HISTFILE=.drill-history bash --rcfile ${../../lib/open.bashrc}";
  keys = [ "Up" "C-w" "backup/" "Enter" "C-d" ];
}
