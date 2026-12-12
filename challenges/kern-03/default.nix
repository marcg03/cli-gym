{
  title = "Fix file watching";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ kmod e2fsprogs procps systemd coreutils ];
      serviceConfig.Type = "oneshot";
      script = ''
        sysctl -w fs.inotify.max_user_instances=0
        echo hello > /root/app.log
      '';
    };
  };
}
