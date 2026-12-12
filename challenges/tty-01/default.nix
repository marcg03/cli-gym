{
  title = "Find your terminal";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p.procps ];
  # Works on its terminal: the self-test runs on a pty.
  tty = true;
}
