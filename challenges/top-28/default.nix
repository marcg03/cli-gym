{
  title = "Stop the largest memory user from inside top";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  init = ../../lib/top-zoo.sh;
  tools = p: [ p.python3 ];
  open = "top";
  keys = [ "M" "k" "Enter" "Enter" "q" ];
}
