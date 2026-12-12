{
  title = "Ask pkg-config for a version";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  tools = p: [ p.gcc p.binutils p.pkg-config ];
}
