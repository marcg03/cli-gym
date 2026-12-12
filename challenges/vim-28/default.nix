{
  title = "Run normal keys on every line";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim app.js";
  keys = [ ":%norm A;" "Enter" ":wq" "Enter" ];
}
