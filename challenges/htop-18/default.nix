{
  title = "Add a column to htop";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  init = ../../lib/top-zoo.sh;
  tools = p: [ p.python3 p.htop ];
  open = "htop";
  keys = [ "F2" "Down" "Down" "Down" "Right" "Right" "Right" "Down" "Down" "Down" "Enter" "F10" "q" ];
}
