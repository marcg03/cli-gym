{
  title = "Read a process's real and effective uid";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    users.users.alice.isNormalUser = true;
    environment.systemPackages = with pkgs; [ util-linux ];
    systemd.services.worker = {
      wantedBy = [ "multi-user.target" ];
      serviceConfig.ExecStart = "${pkgs.util-linux}/bin/setpriv --ruid=1000 --euid=65534 ${pkgs.coreutils}/bin/sleep infinity";
    };
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ coreutils ];
      serviceConfig.Type = "oneshot";
      script = ''
        
      '';
    };
  };
}
