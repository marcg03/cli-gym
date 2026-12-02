{
  title = "Keep a folder across wiped boots";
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
      path = with pkgs; [ kmod e2fsprogs lvm2 cryptsetup util-linux coreutils systemd ];
      serviceConfig.Type = "oneshot";
      script = ''
        mkfs.ext4 -q /dev/vda
        mkdir -p /persist
        mount /dev/vda /persist
        mkdir -p /persist/srv /srv /var/lib/app
        mount --bind /persist/srv /srv
        echo "token=e1f0c2" > /var/lib/app/config
      '';
    };
  };
}
