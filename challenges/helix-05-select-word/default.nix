{
  title = "Select a word";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  tools = p: [ p.helix ];
  open = "hx greet.txt";
  keys = [ "e" "c" "goodbye" "Escape" ":wq" "Enter" ];
}
