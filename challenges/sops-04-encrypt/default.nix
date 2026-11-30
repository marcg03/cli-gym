{
  title = "Encrypt a new secret";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/sops-check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p.sops ];
}
