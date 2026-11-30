{
  title = "Decrypt as the host, with its SSH key";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p.sops p.ssh-to-age ];
}
