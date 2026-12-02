{
  title = "Add cursors below";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  tools = p: [ p.helix ];
  open = "hx list.txt";
  keys = [ "C" "C" "C" "i" "- " "Escape" ":wq" "Enter" ];
}
