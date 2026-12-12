{
  title = "Make a man page from Markdown";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/man-page-check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ (import ../../lib/docs.nix p) p.pandoc ];
}
