{
  title = "Make a folder and move into it";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  tools = p: [ p.yazi ];
  open = "yazi";
  keys = [ "a" "drafts/" "Enter" "j" "x" "k" "l" "p" "q" ];
}
