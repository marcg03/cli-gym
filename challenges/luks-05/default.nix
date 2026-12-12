{
  title = "Add a passphrase to LUKS";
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
        printf gym | cryptsetup luksFormat --batch-mode --pbkdf-memory 65536 /dev/vda
      '';
    };
  };
}
