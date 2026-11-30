{
  title = "Repeat with a count";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim app.log";
  keys = [ "3dd" ":wq" "Enter" ];
  maxKeys = 7;
}
