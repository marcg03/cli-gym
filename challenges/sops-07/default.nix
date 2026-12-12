{
  title = "Change one value without an editor";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/sops-check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p.sops ];
}
