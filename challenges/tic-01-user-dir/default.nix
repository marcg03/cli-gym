{
  title = "Compile a terminfo entry for yourself";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  tools = p: [ p.ncurses ];
  # Works on its terminal: the self-test runs on a pty.
  tty = true;
}
