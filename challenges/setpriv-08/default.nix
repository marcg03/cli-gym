{
  title = "Drop root's groups too";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    users.groups.devs = { };
    users.users.alice = { isNormalUser = true; extraGroups = [ "devs" ]; };
    environment.systemPackages = with pkgs; [ util-linux ];
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ coreutils ];
      serviceConfig.Type = "oneshot";
      script = ''
        cat > /root/as-alice <<'EOF'
        #!/bin/sh
        exec setpriv --reuid=alice -- "$@"
        EOF
        chmod 755 /root/as-alice
        echo "db password: s3cret" > /srv/root-only.txt
        chmod 640 /srv/root-only.txt
      '';
    };
  };
}
