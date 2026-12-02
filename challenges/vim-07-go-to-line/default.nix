{
  title = "Go to a line";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim report.txt";
  keys = [ "17G" "dd" ":wq" "Enter" ];
}
