{
  title = "Keep a capability across exec";
  difficulty = "hard";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [ python3 ];
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ coreutils ];
      serviceConfig.Type = "oneshot";
      script = ''
        cat > /root/serve <<'EOF'
        #!/usr/bin/env python3
        import os, socket
        s = socket.socket(); s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        s.bind(("127.0.0.1", 80))
        open("/tmp/serve.ok", "w").write(str(os.getuid()))
        EOF
        chmod 755 /root/serve
      '';
    };
  };
}
