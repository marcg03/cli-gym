{
  title = "Move by words";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim note.txt";
  keys = [ "w" "dw" ":wq" "Enter" ];
}
