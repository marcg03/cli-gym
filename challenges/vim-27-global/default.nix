{
  title = "Delete every matching line";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim app.log";
  keys = [ ":g/DEBUG/d" "Enter" ":wq" "Enter" ];
}
