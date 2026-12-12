{
  title = "Print a string without quotes in jq, yq and nix";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p.jq p."yq-go" (import ../../lib/nix.nix p) ];
}
