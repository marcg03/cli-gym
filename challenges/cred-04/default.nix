{
  title = "Fix sudo inside a service";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    users.users.alice.isNormalUser = true;
    security.sudo.extraRules = [{
      users = [ "alice" ];
      commands = [{ command = "/run/current-system/sw/bin/touch /var/lib/deploy.ok"; options = [ "NOPASSWD" ]; }];
    }];
    systemd.services.deploy = {
      wantedBy = [ "multi-user.target" ];
      serviceConfig = {
        Type = "oneshot";
        User = "alice";
        NoNewPrivileges = true;
        ExecStart = "/run/wrappers/bin/sudo -n /run/current-system/sw/bin/touch /var/lib/deploy.ok";
      };
    };
  };
}
