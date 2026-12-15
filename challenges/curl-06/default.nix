{
  title = "Post JSON to an API";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  tools = p: [ p.curl (import ../../lib/httpd.nix p) ];
}
