{
  title = "Limit a running container's memory";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  mem = 1536;
  machine = import ../../lib/podman.nix {
    extra = ''
      podman run -d --name web gym-app:1 sleep infinity
      podman inspect -f '{{.State.Pid}}' web > /run/web.pid
    '';
  };
}
