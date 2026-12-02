{
  title = "Delete a line";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim notes.txt";
  keys = [ "dd" ":wq" "Enter" ];
}
