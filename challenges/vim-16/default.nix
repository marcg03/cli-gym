{
  title = "Repeat the last change";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim app.js";
  keys = [ "A;" "Escape" "j" "." "j" "." ":wq" "Enter" ];
}
