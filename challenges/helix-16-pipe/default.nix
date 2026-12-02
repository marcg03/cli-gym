{
  title = "Filter through a command";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  tools = p: [ p.helix ];
  open = "hx names.txt";
  keys = [ "%" "|" "sort" "Enter" ":wq" "Enter" ];
}
