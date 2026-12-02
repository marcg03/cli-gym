{
  title = "Fix a user who can't log in";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    users.users.alice = { isNormalUser = true; password = "alice"; };
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ kmod coreutils shadow gnused ];
      serviceConfig.Type = "oneshot";
      script = ''
        chage -E 0 alice
      '';
    };
  };
}
