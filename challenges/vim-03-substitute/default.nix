{
  title = "Substitute in every line";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim urls.txt";
  keys = [ ":%s/http:/https:/" "Enter" ":wq" "Enter" ];
  maxKeys = 25;
}
