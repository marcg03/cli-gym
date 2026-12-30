{
  title = "Fix a container that can't start its workers";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  mem = 1536;
  machine = import ../../lib/podman.nix {
    extra = ''
      podman run -d --name pool --pids-limit 5 gym-app:1 sh -c 'for i in $(seq 10); do sleep infinity & done; wait'
    '';
  };
}
