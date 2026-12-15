{
  title = "Delete a record through an API";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  tools = p: [ p.curl (import ../../lib/httpd.nix p) ];
}
