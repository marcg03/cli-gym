{
  title = "Lower the busiest process's priority from inside top";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  init = ../../lib/top-zoo.sh;
  tools = p: [ p.python3 ];
  open = "top";
  keys = [ "r" "Enter" "10" "Enter" "q" ];
}
