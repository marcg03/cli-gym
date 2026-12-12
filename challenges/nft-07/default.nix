{
  title = "Drop traffic to a port";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    networking.firewall.enable = false;
    environment.systemPackages = with pkgs; [ nftables conntrack-tools ];
    systemd.services.web = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      serviceConfig.ExecStart = "${pkgs.python3Minimal}/bin/python3 -m http.server 8080";
    };
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ iproute2 nftables kmod ];
      serviceConfig.Type = "oneshot";
      script = ''
        nft add table inet filter
        nft add chain inet filter input "{ type filter hook input priority 0; policy accept; }"
      '';
    };
  };
}
