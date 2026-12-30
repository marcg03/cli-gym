{
  title = "Find which container ran out of memory";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  mem = 1536;
  machine = import ../../lib/podman.nix {
    extra = ''
      podman run -d --name api --memory 50m gym-app:1 sleep infinity
      podman run -d --name mailer --memory 50m gym-app:1 sleep infinity
      podman run --name importer --memory 50m gym-app:1 sh -c 'dd if=/dev/zero of=/dev/null bs=200M count=1; exit $?' || true
      podman stop -t 1 api
      podman kill mailer
    '';
  };
}
