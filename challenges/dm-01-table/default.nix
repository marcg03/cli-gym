{
  title = "Read a device-mapper table";
  difficulty = "easy";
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
        dmsetup create data --table "0 131072 linear /dev/vda 65536"
      '';
    };
  };
}
