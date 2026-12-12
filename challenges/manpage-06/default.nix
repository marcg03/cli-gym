{
  title = "Make a man page from --help";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/man-page-check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ (import ../../lib/docs.nix p) p.help2man ];
}
