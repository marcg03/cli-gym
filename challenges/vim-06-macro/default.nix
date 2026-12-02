{
  title = "Record a macro";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim fruits.txt";
  keys = [ "qaI\"" "Escape" "A\"," "Escape" "jq" "4@a" ":wq" "Enter" ];
}
