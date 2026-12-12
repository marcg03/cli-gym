{
  title = "Fix an unreachable network";
  difficulty = "medium";
  kind = "react";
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
        ip netns add blue
        ip link add veth0 type veth peer name veth1
        ip link set veth1 netns blue
        ip -n blue addr add 10.30.0.2/24 dev veth1
        ip -n blue link set veth1 up
        ip -n blue link set lo up
        ip addr add 10.30.0.1/24 dev veth0
      '';
    };
  };
}
