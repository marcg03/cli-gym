{
  title = "Find a container's cgroup";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  mem = 1536;
  machine = import ../../lib/podman.nix {
    extra = ''
      for c in api web db; do podman run -d --name $c gym-app:1 sleep infinity; done
    '';
  };
}
