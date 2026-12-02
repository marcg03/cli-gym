{
  title = "Reuse the last argument";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  start = ./start;
  tools = [ "bashInteractive" ];
  open = "HISTFILE=.drill-history bash --rcfile ${../../lib/open.bashrc}";
  keys = [ "touch " "M-." "/main.c" "Enter" "C-d" ];
}
