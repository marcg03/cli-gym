{
  title = "Let users open a folder they can't list";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    users.users.alice.isNormalUser = true;
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ coreutils ];
      serviceConfig.Type = "oneshot";
      script = ''
        mkdir -p /srv/vault
        echo 7f3a9c > /srv/vault/key.txt
        echo plan > /srv/vault/plan.txt
        chmod 644 /srv/vault/key.txt /srv/vault/plan.txt
        chmod 700 /srv/vault
      '';
    };
  };
}
