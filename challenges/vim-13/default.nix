{
  title = "Replace one character";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim app.conf";
  keys = [ "j" "rp" ":wq" "Enter" ];
}
