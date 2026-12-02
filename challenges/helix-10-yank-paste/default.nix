{
  title = "Copy a line";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  tools = p: [ p.helix ];
  open = "hx hosts.txt";
  keys = [ "x" "y" "p" ":wq" "Enter" ];
}
