{
  title = "Load an image from a file";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  mem = 1536;
  machine = import ../../lib/podman.nix { load = false; };
}
