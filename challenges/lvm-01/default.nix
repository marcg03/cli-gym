{
  title = "List the logical volumes";
  difficulty = "easy";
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
      path = with pkgs; [ kmod e2fsprogs lvm2 cryptsetup mdadm util-linux coreutils systemd iproute2 nftables procps ];
      serviceConfig.Type = "oneshot";
      script = ''
        vgcreate -q data /dev/vda
        lvcreate -q -L 40M -n web data
        lvcreate -q -L 40M -n db data
        lvcreate -q -L 20M -n cache data
        vgcreate -q backup /dev/vdb
        lvcreate -q -L 40M -n archive backup
        lvcreate -q -L 20M -n logs backup
        lvcreate -q -L 20M -n scratch backup
      '';
    };
  };
}
