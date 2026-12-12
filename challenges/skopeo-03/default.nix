{
  title = "Copy an image into podman's store";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  mem = 1536;
  tools = p: [ p.skopeo p.jq ];
  machine = import ../../lib/podman.nix { load = false; };
}
