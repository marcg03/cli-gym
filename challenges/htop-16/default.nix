{
  title = "Stop several processes at once in htop";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  init = ../../lib/top-zoo.sh;
  tools = p: [ p.python3 p.htop ];
  open = "htop";
  keys = [ "\\" "worker" "Enter" "Space" "Space" "k" "Enter" "q" ];
}
