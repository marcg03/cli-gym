{
  title = "Save some lines to a file";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim app.log";
  keys = [ ":4,5w errors.txt" "Enter" ":q" "Enter" ];
}
