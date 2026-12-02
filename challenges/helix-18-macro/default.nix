{
  title = "Record a macro";
  difficulty = "hard";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  tools = p: [ p.helix ];
  open = "hx fruits.txt";
  keys = [ "Q" "i\"" "Escape" "A\"," "Escape" "j" "gh" "Q" "4q" ":wq" "Enter" ];
}
