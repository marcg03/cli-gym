{
  title = "Find a swap file's resume offset";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  disks = [ 256 ];
  machine = { pkgs, ... }: {
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ kmod e2fsprogs lvm2 cryptsetup util-linux coreutils systemd ];
      serviceConfig.Type = "oneshot";
      script = ''
        mkfs.ext4 -q /dev/vda
        mkdir -p /mnt
        mount /dev/vda /mnt
        dd if=/dev/zero of=/mnt/swapfile bs=1M count=64 status=none
        chmod 600 /mnt/swapfile
        mkswap /mnt/swapfile
      '';
    };
  };
}
