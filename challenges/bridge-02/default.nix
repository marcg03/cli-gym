{
  title = "Make the root read-only four ways";
  difficulty = "hard";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/box-check.sh;
  solution = ./solution.sh;
  mem = 1536;
  tools = p: [ p.bubblewrap ];
  machine = import ../../lib/podman.nix { };
}
