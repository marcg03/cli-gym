{
  title = "Download only the start of a file";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  tools = p: [ p.curl (import ../../lib/httpd.nix p) ];
}
