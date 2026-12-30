{
  title = "Fix a slow container on an idle machine";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  mem = 1536;
  machine = import ../../lib/podman.nix {
    extra = ''
      podman run -d --name api --cpus 0.05 gym-app:1 sh -c 'while :; do :; done'
      podman inspect -f '{{.State.Pid}}' api > /run/api.pid
    '';
  };
}
