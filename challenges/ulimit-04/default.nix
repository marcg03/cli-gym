{
  title = "Fix fork failures in a fresh shell";
  difficulty = "hard";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    users.users.alice.isNormalUser = true;
    security.pam.loginLimits = [
      { domain = "alice"; type = "-"; item = "nproc"; value = "20"; }
    ];
    systemd.services.crawler = {
      wantedBy = [ "multi-user.target" ];
      path = with pkgs; [ coreutils ];
      serviceConfig.User = "alice";
      script = "for i in $(seq 25); do sleep infinity & done; wait";
    };
  };
}
