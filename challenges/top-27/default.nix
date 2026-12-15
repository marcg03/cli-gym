{
  title = "Make top refresh faster and keep it";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  init = ../../lib/top-zoo.sh;
  tools = p: [ p.python3 ];
  open = "top";
  keys = [ "d" "1" "Enter" "W" "q" ];
}
