{
  title = "Read a file from an image that always runs its own program";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/podman.nix { tool = true; };
}
