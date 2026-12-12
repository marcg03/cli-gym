{
  title = "Delete a paragraph";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim notes.md";
  keys = [ "}" "j" "dap" ":wq" "Enter" ];
}
