{
  title = "Substitute in every line";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim urls.txt";
  keys = [ ":%s/http:/https:/" "Enter" ":wq" "Enter" ];
}
