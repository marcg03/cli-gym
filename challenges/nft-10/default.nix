{
  title = "Find a firewall rule that blocks a port";
  difficulty = "medium";
  kind = "react";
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
        nft -f - <<'NFT'
        table inet hardening {
          chain early {
            type filter hook input priority -10; policy accept;
            ct state established,related accept
            tcp dport { 22, 80, 443 } accept
            tcp dport 8000-8999 drop
          }
        }
        NFT
      '';
    };
  };
}
