{
  title = "Paste the last yank";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim app.conf";
  keys = [ "yy" "j" "dd" "G" "\"0p" ":wq" "Enter" ];
}
