{
  title = "Unblock a process stuck on a disk";
  difficulty = "hard";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  disks = [ 64 ];
  machine = { pkgs, ... }: {
    systemd.services.reader = {
      serviceConfig.ExecStart = "${pkgs.coreutils}/bin/dd if=/dev/mapper/slow of=/dev/null bs=4k count=1 iflag=direct";
    };
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ kmod lvm2 util-linux coreutils procps systemd ];
      serviceConfig.Type = "oneshot";
      script = ''
        dmsetup create slow --table "0 $(blockdev --getsz /dev/vda) linear /dev/vda 0"
        dmsetup suspend slow
        sysctl -w kernel.hung_task_timeout_secs=10
        systemctl start --no-block reader.service
      '';
    };
  };
}
