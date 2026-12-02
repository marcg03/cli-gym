{
  title = "List the compiler's built-in macros";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  tools = p: [ p.gcc p.binutils ];
}
