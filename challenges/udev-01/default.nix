{
  title = "Find a filesystem by UUID";
  difficulty = "easy";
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
        mkfs.ext4 -q /dev/vda
        udevadm settle
      '';
    };
  };
}
