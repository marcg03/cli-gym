{
  title = "Make a volume group";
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
        pvcreate -q /dev/vda /dev/vdb
      '';
    };
  };
}
