{
  title = "Save the end of a log from where trouble starts";
  difficulty = "hard";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "less app.log";
  keys = [ "/FATAL" "Enter" "|$" "cat > tail.txt" "Enter" "q" ];
}
