{
  title = "Bring back a missing WiFi interface";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.iw ];
    systemd.services.wifi = {
      wantedBy = [ "multi-user.target" ];
      before = [ "getty.target" ];
      serviceConfig.Type = "oneshot";
      script = ''
        printf 'options mac80211_hwsim radios=0\n' > /etc/modprobe.d/wifi.conf
        ${pkgs.kmod}/bin/modprobe mac80211_hwsim
      '';
    };
  };
}
