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
        vgcreate -q data /dev/vda /dev/vdb
        lvcreate -q -L 40M -n web data
        lvcreate -q -L 60M -n db data
        vgcreate -q -f spare /dev/vdb 2>/dev/null || true
      '';
    };
  };
}
