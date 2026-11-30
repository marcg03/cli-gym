{
  title = "Change inside quotes";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim app.conf";
  keys = [ "ci\"" "prod" "Escape" ":wq" "Enter" ];
  maxKeys = 12;
}
