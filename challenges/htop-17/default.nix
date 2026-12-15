{
  title = "Lower a process's priority in htop";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  init = ../../lib/top-zoo.sh;
  tools = p: [ p.python3 p.htop ];
  open = "htop";
  keys = [ "/" "cruncher" "Enter" "[" "[" "[" "[" "[" "q" ];
}
