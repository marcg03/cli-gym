{
  title = "Call an API that needs a key header";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  tools = p: [ p.curl (import ../../lib/httpd.nix p) ];
}
