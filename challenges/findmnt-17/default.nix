{
  title = "Script the binds from /persist";
  difficulty = "hard";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  disks = [ 64 64 ];
  machine = { pkgs, ... }: {
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ kmod e2fsprogs util-linux coreutils ];
      serviceConfig.Type = "oneshot";
      script = ''
        mkfs.ext4 -q -L persist /dev/vda
        mkfs.ext4 -q -L archive /dev/vdb
        mkdir -p /persist /media/archive /mnt/backup /scratch
        mount /dev/vdb /persist
        for d in /srv /var/log/app /var/lib/app; do
          mkdir -p /persist$d $d
          mount --bind /persist$d $d
        done
        mkdir -p /srv/www
        mount -o ro,noatime /dev/vda /media/archive
        mount -o ro /dev/vda /mnt/backup
        mount -t tmpfs -o size=16m,mode=1777 scratch /scratch
      '';
    };
  };
}
