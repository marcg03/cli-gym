{
  title = "Add a column to top";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  init = ../../lib/top-zoo.sh;
  tools = p: [ p.python3 ];
  open = "top";
  keys = [ "f" "Down" "Down" "Down" "Down" "d" "q" "W" "q" ];
}
