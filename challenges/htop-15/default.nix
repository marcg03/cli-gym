{
  title = "Find and stop a process in htop";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  init = ../../lib/top-zoo.sh;
  tools = p: [ p.python3 p.htop ];
  open = "htop";
  keys = [ "/" "4343" "Enter" "k" "Enter" "q" ];
}
