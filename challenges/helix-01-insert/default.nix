{
  title = "Insert text";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  tools = p: [ p.helix ];
  open = "hx todo.txt";
  keys = [ "i" "- " "Escape" ":wq" "Enter" ];
}
