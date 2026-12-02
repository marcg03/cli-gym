{
  title = "Open a file with the picker";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  tools = p: [ p.helix ];
  open = "hx app.conf";
  keys = [ "Space" "f" "notes" "Enter" "A" ": done" "Escape" ":wqa" "Enter" ];
}
