{
  title = "Find the failed disk of an array";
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
      path = with pkgs; [ kmod e2fsprogs lvm2 mdadm util-linux coreutils systemd ];
      serviceConfig.Type = "oneshot";
      script = ''
        yes | mdadm --create /dev/md0 --run --level=1 --raid-devices=2 --metadata=1.2 /dev/vda /dev/vdb
        mdadm --wait /dev/md0 || true
        mdadm /dev/md0 --fail /dev/vdb
      '';
    };
  };
}
