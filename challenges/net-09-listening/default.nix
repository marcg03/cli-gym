{
  title = "Find what port a service listens on";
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
      serviceConfig.ExecStart = "${pkgs.python3Minimal}/bin/python3 -m http.server 8731";
    };
  };
}
