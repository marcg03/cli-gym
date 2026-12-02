{
  title = "Read a file's capabilities";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [ libcap ];
    systemd.services.gym-files = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = [ pkgs.libcap pkgs.coreutils ];
      serviceConfig.Type = "oneshot";
      script = ''
        cp ${pkgs.coreutils}/bin/sleep /root/pinger
        setcap cap_net_raw,cap_net_admin+ep /root/pinger
      '';
    };
  };
}
