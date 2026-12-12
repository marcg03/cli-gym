{
  title = "Use jq's answer in a shell test";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ (p.lib.getBin p.jq) ];
}
