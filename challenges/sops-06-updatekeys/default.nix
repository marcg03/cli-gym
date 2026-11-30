{
  title = "Let a new host decrypt old secrets";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/sops-check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p.sops ];
}
