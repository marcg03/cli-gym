{
  title = "Fix a filesystem smaller than its volume";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  disks = [ 256 256 ];
  machine = { pkgs, ... }: {
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ kmod e2fsprogs lvm2 cryptsetup util-linux coreutils systemd ];
      serviceConfig.Type = "oneshot";
      script = ''
        vgcreate -q data /dev/vda /dev/vdb
        lvcreate -q -L 200M -n web data
        mkfs.ext4 -q /dev/data/web
        lvextend -q -L 300M data/web
        mkdir -p /srv
        mount /dev/data/web /srv
      '';
    };
  };
}
