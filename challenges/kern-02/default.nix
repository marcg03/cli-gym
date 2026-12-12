{
  title = "Let users read the kernel log";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    users.users.alice = { isNormalUser = true; };
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ kmod e2fsprogs procps systemd coreutils ];
      serviceConfig.Type = "oneshot";
      script = ''
        sysctl -w kernel.dmesg_restrict=1
      '';
    };
  };
}
