{
  title = "Open a new line";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  tools = p: [ p.helix ];
  open = "hx fruits.txt";
  keys = [ "o" "bananas" "Escape" ":wq" "Enter" ];
}
