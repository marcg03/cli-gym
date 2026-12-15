{
  title = "Reverse btop's sort order";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  init = ../../lib/top-zoo.sh;
  tools = p: [ p.python3 p.btop ];
  open = "btop";
  keys = [ "r" "q" ];
}
