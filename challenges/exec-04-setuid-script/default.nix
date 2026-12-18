{
  title = "Run a setuid script";
  difficulty = "easy";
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
        echo "Q4 revenue: 1.2M" > /root/report.txt
        chmod 600 /root/report.txt
        chmod 711 /root
        mkdir -p /opt/bin
        cat > /opt/bin/report <<'EOF'
        #!/run/current-system/sw/bin/sh
        echo "real uid $(id -ru), effective uid $(id -u)"
        cat /root/report.txt
        EOF
        chmod 4755 /opt/bin/report
      '';
    };
  };
}
