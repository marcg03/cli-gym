{
  title = "Jump to a character";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim app.conf";
  keys = [ "f;" "x" ":wq" "Enter" ];
}
