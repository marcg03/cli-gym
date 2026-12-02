{
  title = "See how much of a file is cached";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  disks = [ 128 ];
  machine = { pkgs, ... }:
    {
      systemd.services.gym-world = {
        wantedBy = [ "multi-user.target" ];
        after = [ "gym-setup.service" ];
        before = [ "getty.target" ];
        path = with pkgs; [ kmod e2fsprogs util-linux coreutils ];
        serviceConfig.Type = "oneshot";
        script = ''
          mkfs.ext4 -q /dev/vda
          mkdir -p /data
          mount /dev/vda /data
          head -c 64M /dev/urandom > /data/big
          sync
          echo 3 > /proc/sys/vm/drop_caches
          head -c 24M /data/big > /dev/null
        '';
      };
    };
}
