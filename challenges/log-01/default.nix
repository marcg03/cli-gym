{
  title = "Read the kernel log";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  # The journal gets no kernel messages here, so journalctl -k can't answer.
  machine = { pkgs, ... }: {
    services.journald.settings.Journal.ReadKMsg = false;
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ kmod e2fsprogs lvm2 cryptsetup mdadm util-linux coreutils systemd iproute2 nftables procps ];
      serviceConfig.Type = "oneshot";
      script = ''
        echo "<5>gym: disk tray opened, ticket 4f9a2c" > /dev/kmsg
      '';
    };
  };
}
