{
  title = "Remove an account by hand";
  difficulty = "hard";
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
      path = with pkgs; [ coreutils shadow ];
      serviceConfig.Type = "oneshot";
      script = ''
        mkdir -p /var/lib/gym/before
        for f in passwd shadow group gshadow subuid subgid; do
          [ -e /etc/$f ] && cp -p /etc/$f /var/lib/gym/before/$f
        done
        useradd -m carol
      '';
    };
  };
}
