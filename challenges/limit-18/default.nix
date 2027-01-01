{
  title = "Change a limit of one running process";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/limit-drill.nix {
    config = { pkgs, ... }: {
      systemd.services.gym-world = {
        wantedBy = [ "multi-user.target" ];
        before = [ "getty.target" ];
        serviceConfig = { Type = "oneshot"; RemainAfterExit = true; KillMode = "process"; };
        path = [ pkgs.systemd pkgs.util-linux ];
        script = ''
          prlimit --nofile=1024:8192 sleep 4242 > /dev/null 2>&1 &
          until pid=$(${pkgs.procps}/bin/pgrep -fx "sleep 4242"); do sleep 0.1; done
          echo $pid > /run/server.pid
        '';
      };
    };
  };
}
