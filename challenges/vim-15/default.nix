{
  title = "Copy a line";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim hosts.txt";
  keys = [ "yy" "p" ":wq" "Enter" ];
}
