{
  title = "Append to a line";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  tools = p: [ p.helix ];
  open = "hx todo.txt";
  keys = [ "A" " today" "Escape" ":wq" "Enter" ];
}
