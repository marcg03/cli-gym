{
  title = "Give a bare uid a name";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [ util-linux ];
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ coreutils ];
      serviceConfig.Type = "oneshot";
      script = ''
        cat > /root/as-runner <<'EOF'
        #!/bin/sh
        exec setpriv --reuid=1234 --regid=1234 --clear-groups bash -i
        EOF
        chmod 755 /root/as-runner
      '';
    };
  };
}
