{
  title = "Find and stop a process in btop";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  init = ../../lib/top-zoo.sh;
  tools = p: [ p.python3 p.btop ];
  open = "btop";
  keys = [ "f" "4" "3" "4" "3" "Enter" "Down" "t" "Enter" "q" ];
}
