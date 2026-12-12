{
  title = "Ask terminfo for the color count";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  # Works on its terminal: the self-test runs on a pty.
  tty = true;
}
