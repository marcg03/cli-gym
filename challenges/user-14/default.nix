{
  title = "Find why an added user vanished";
  difficulty = "hard";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    users.mutableUsers = false;
    users.users.root.hashedPassword = "";
    users.users.alice.isNormalUser = true;
    environment.systemPackages = with pkgs; [ jq ];
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ coreutils shadow ];
      serviceConfig.Type = "oneshot";
      script = ''
        useradd -m carol
        /run/current-system/activate >/dev/null 2>&1 || true
      '';
    };
  };
}
