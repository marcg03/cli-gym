{
  title = "Fix a limit a normal user's container can't have";
  difficulty = "hard";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  mem = 1536;
  machine = import ../../lib/systemd-drill.nix {
    config = import ../../lib/podman.nix {
      config.users.users.alice = { uid = 1000; linger = true; };
      extra = ''
        cat > /home/alice/run.sh <<'EOF'
        #!/bin/sh
        podman image exists gym-app:1 || podman load -q -i /srv/images/gym-app.tar
        podman run -d --replace --name pinned --network none --cpuset-cpus 0 gym-app:1 sleep infinity
        EOF
        chmod 755 /home/alice/run.sh
      '';
    };
  };
}
