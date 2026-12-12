{
  title = "Schedule a job with a timer";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "backup.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "backup" "echo backup"}
        Type=oneshot
      '';
    };
  };
}
