{
  title = "Change to the end of the line";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim app.conf";
  keys = [ "f3" "C" "90" "Escape" ":wq" "Enter" ];
}
