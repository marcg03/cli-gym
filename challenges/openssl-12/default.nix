{
  title = "Get a certificate's SHA-256 fingerprint";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p.openssl ];
}
