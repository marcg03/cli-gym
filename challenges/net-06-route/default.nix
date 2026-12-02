{
  title = "Add a route";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    networking.firewall.enable = false;
    environment.systemPackages = with pkgs; [ nftables conntrack-tools ];
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ iproute2 nftables kmod ];
      serviceConfig.Type = "oneshot";
      script = ''
        ip link add dummy0 type dummy
        ip addr add 10.9.0.1/24 dev dummy0
        ip link set dummy0 up
      '';
    };
  };
}
