{
  title = "Hide /home four ways";
  difficulty = "hard";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/box-check.sh;
  solution = ./solution.sh;
  tools = p: [ p.bubblewrap p.nsjail ];
  machine = { users.users.alice.isNormalUser = true; };
}
