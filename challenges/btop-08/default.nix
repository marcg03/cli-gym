{
  title = "Lower a process's priority in btop";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  init = ../../lib/top-zoo.sh;
  tools = p: [ p.python3 p.btop ];
  open = "btop";
  keys = [ "f" "c" "r" "u" "n" "c" "h" "e" "r" "Enter" "Down" "N" "7" "Enter" "q" ];
}
