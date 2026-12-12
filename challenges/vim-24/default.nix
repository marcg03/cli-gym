{
  title = "Insert on several lines";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim db.conf";
  keys = [ "C-v" "3j" "I" "# " "Escape" ":wq" "Enter" ];
}
