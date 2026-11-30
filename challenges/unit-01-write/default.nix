{
  title = "Write a service unit";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
    };
  };
}
