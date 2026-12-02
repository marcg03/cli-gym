{
  title = "Pass a shell value into jq";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ (p.lib.getBin p.jq) ];
}
