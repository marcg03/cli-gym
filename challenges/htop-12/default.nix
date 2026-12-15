{
  title = "Reverse htop's sort order";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  init = ../../lib/top-zoo.sh;
  tools = p: [ p.python3 p.htop ];
  open = "htop";
  keys = [ "I" "q" ];
}
