{
  title = "Use named registers";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim parts.txt";
  keys = [ "\"ayy" "jj" "\"byy" "\"ap" "\"bp" ":wq" "Enter" ];
}
