{
  title = "Build an image from a Containerfile";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  mem = 1536;
  start = ./start;
  machine = import ../../lib/podman.nix { };
}
