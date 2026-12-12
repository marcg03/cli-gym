{
  title = "List block devices";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  disks = [ 64 64 32 ];
  # Partitions on vda and vdb, so a plain lsblk lists more than the disks.
  machine = { pkgs, ... }: {
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ util-linux coreutils systemd ];
      serviceConfig.Type = "oneshot";
      script = ''
        printf 'label: gpt\n,24M\n,\n' | sfdisk -q /dev/vda
        printf 'label: dos\n,\n' | sfdisk -q /dev/vdb
        udevadm settle
      '';
    };
  };
}
