{
  title = "Show only btop's process box";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  init = ../../lib/top-zoo.sh;
  tools = p: [ p.python3 p.btop ];
  open = "btop";
  keys = [ "1" "2" "3" "q" ];
}
