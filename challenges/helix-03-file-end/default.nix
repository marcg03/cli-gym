{
  title = "Jump to the last line";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  tools = p: [ p.helix ];
  open = "hx sum.js";
  keys = [ "ge" "A" ";" "Escape" ":wq" "Enter" ];
}
