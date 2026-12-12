{
  title = "Fix a device that returns I/O errors";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  disks = [ 128 ];
  machine = { pkgs, ... }: {
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ kmod e2fsprogs lvm2 mdadm util-linux coreutils systemd ];
      serviceConfig.Type = "oneshot";
      script = ''
        n=$(blockdev --getsz /dev/vda)
        h=$((n / 2))
        printf '0 %s linear /dev/vda 0\n%s %s error\n' $h $h $((n - h)) | dmsetup create data
      '';
    };
  };
}
