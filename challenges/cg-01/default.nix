{
  title = "See a service's processes";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  # worker runs a parent, two children and one process detached from it. stray is the
  # same command outside worker, so looking for sleep finds too many.
  machine = { pkgs, ... }: {
    systemd.services.worker = {
      wantedBy = [ "multi-user.target" ];
      script = ''
        sleep infinity &
        sleep infinity &
        (sleep infinity &)
        wait
      '';
    };
    systemd.services.stray = {
      wantedBy = [ "multi-user.target" ];
      serviceConfig.ExecStart = "${pkgs.coreutils}/bin/sleep infinity";
    };
  };
}
