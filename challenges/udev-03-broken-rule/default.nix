{
  title = "Fix a udev rule that does nothing";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  disks = [ 64 ];
  machine = { pkgs, ... }: {
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ kmod e2fsprogs procps systemd coreutils ];
      serviceConfig.Type = "oneshot";
      script = ''
        mkdir -p /run/udev/rules.d
        echo 'KERNEL=="vda", SYMLINK=="backup"' > /run/udev/rules.d/90-backup.rules
        udevadm control --reload
      '';
    };
  };
}
