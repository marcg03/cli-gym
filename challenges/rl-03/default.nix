{
  title = "Search the history";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  start = ./start;
  tools = p: [ p.bashInteractive ];  # bash with readline, also in the self-test
  # A history of its own, so the commands you typed in the gym don't get in the way.
  open = "HISTFILE=.drill-history bash --rcfile ${../../lib/open.bashrc}";
  keys = [ "C-r" "bak" "Enter" "C-d" ];
}
