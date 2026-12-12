{
  title = "Fix a name that ignores /etc/hosts";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ kmod coreutils gnused systemd ];
      serviceConfig.Type = "oneshot";
      script = ''
        cp --remove-destination "$(readlink -f /etc/nsswitch.conf)" /etc/nsswitch.conf
        chmod u+w /etc/nsswitch.conf
        sed -i 's/^hosts:.*/hosts: dns/' /etc/nsswitch.conf
        cp --remove-destination "$(readlink -f /etc/hosts)" /etc/hosts
        chmod u+w /etc/hosts
        echo "10.4.0.7 db.internal" >> /etc/hosts
        systemctl restart nscd
      '';
    };
  };
}
