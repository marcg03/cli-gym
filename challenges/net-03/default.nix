{
  title = "Read the routing table";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ kmod e2fsprogs lvm2 cryptsetup mdadm util-linux coreutils systemd iproute2 nftables procps ];
      serviceConfig.Type = "oneshot";
      script = ''
        ip link add lab7 type dummy
        ip addr add 10.77.3.14/24 dev lab7
        ip link set lab7 up
        ip route add 172.30.0.0/16 via 10.77.3.1
      '';
    };
  };
}
