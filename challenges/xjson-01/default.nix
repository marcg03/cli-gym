{
  title = "Get JSON out of sqlite3";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  tools = p: [ (p.lib.getBin p.sqlite) ];
}
