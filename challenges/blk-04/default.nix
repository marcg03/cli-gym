{
  title = "Unmount a busy filesystem";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  disks = [ 128 ];
  machine = { pkgs, ... }: {
    systemd.services.indexer = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-world.service" ];
      serviceConfig.WorkingDirectory = "/mnt";
      serviceConfig.ExecStart = "${pkgs.coreutils}/bin/sleep infinity";
    };
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ kmod e2fsprogs lvm2 mdadm util-linux coreutils systemd ];
      serviceConfig.Type = "oneshot";
      script = ''
        mkfs.ext4 -q /dev/vda
        mkdir -p /mnt
        mount /dev/vda /mnt
      '';
    };
  };
}
