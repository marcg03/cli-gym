{
  title = "Fix a mount that shows the wrong disk";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  disks = [ 128 128 ];
  machine = { pkgs, ... }: {
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ kmod e2fsprogs lvm2 cryptsetup util-linux coreutils systemd ];
      serviceConfig.Type = "oneshot";
      script = ''
        mkfs.ext4 -q -L data /dev/vda
        mkfs.ext4 -q -L scratch /dev/vdb
        mkdir -p /m /data
        mount /dev/vda /m; echo "the real data" > /m/README; umount /m; rmdir /m
        cp --remove-destination "$(readlink -f /etc/fstab)" /etc/fstab
        chmod u+w /etc/fstab
        echo "/dev/vdb /data ext4 defaults 0 2" >> /etc/fstab
        mount /data
      '';
    };
  };
}
