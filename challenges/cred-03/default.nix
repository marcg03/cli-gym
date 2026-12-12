{
  title = "Drop root for good";
  difficulty = "hard";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    users.users.alice = { isNormalUser = true; uid = 1000; };
    environment.systemPackages = with pkgs; [ python3 ];
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ coreutils ];
      serviceConfig.Type = "oneshot";
      script = ''
        cat > /root/drop.py <<'EOF'
        import os

        os.setgroups([])
        os.setegid(100)
        os.seteuid(1000)

        # untrusted code
        try:
            os.seteuid(0)
            print("got root back:", os.geteuid())
        except PermissionError:
            print("still uid", os.geteuid())
        EOF
      '';
    };
  };
}
