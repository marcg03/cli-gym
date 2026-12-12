{
  title = "Add a header row in sqlite3 output";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  tools = p: [ (p.lib.getBin p.sqlite) ];
}
