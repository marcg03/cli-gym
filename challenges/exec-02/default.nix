{
  title = "Run a program as its owner";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    users.users.alice.isNormalUser = true;
    environment.systemPackages = with pkgs; [  ];
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ coreutils ];
      serviceConfig.Type = "oneshot";
      script = ''
        mkdir -p /opt/bin
        cp "$(readlink -f "$(command -v id)")" /opt/bin/id
        chmod 755 /opt/bin/id
      '';
    };
  };
}
