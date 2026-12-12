{
  title = "Fix a build that reads a file outside the store";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  mem = 1024;
  start = ./start;
  machine = import ../../lib/nix-vm.nix {
    config = { systemd.tmpfiles.rules = [ "f /srv/gym.conf 0644 root root - port=8080" ]; };
  };
}
