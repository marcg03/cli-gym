{
  title = "Keep the output you are reading";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "bash drain.sh | less";
  keys = [ "s" "report.txt" "Enter" "q" ];
}
