{
  title = "Indent a line";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim list.txt";
  keys = [ "j" ">>" ":wq" "Enter" ];
}
