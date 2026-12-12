{
  title = "List what is bind-mounted";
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
      path = with pkgs; [ kmod e2fsprogs lvm2 cryptsetup util-linux coreutils systemd ];
      serviceConfig.Type = "oneshot";
      script = ''
        mkfs.ext4 -q /dev/vda
        mkdir -p /persist
        mount /dev/vda /persist
        for d in /var/lib/nixos /etc/ssh/keys /var/log/app /srv; do
          mkdir -p /persist$d $d
          mount --bind /persist$d $d
        done
      '';
    };
  };
}
