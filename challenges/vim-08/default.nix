{
  title = "Jump to the line's end";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim app.js";
  keys = [ "$" "x" ":wq" "Enter" ];
}
