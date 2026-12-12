{
  title = "Run a command in a running container";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  mem = 1536;
  machine = import ../../lib/podman.nix { extra = ''
      podman run -d --name web gym-app:1 sleep infinity
    ''; };
}
