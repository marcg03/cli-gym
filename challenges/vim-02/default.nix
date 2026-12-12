{
  title = "Append to a line";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim todo.txt";
  keys = [ "A" " today" "Escape" ":wq" "Enter" ];
}
