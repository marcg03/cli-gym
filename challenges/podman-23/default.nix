{
  title = "Fix an app that ignores its container's memory limit";
  difficulty = "hard";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  mem = 1536;
  machine = import ../../lib/podman.nix {
    config = { systemd.services.gym-images.after = [ "gym-setup.service" ]; };
    extra = ''
      podman run -d --name app --memory 128m -v /root/app:/app gym-app:1 /app/start.sh
    '';
  };
}
