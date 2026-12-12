{
  title = "List installed locales";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  tools = p: [ p.glibc.bin ];
}
