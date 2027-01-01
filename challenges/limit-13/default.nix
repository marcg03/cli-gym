{
  title = "Raise the limit of a command that is running";
  difficulty = "medium";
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
          systemd-run --scope -u encode -p MemoryMax=100M ${pkgs.runtimeShell} -c 'exec sleep 4242' &
          until pid=$(${pkgs.procps}/bin/pgrep -fx "sleep 4242"); do sleep 0.1; done
          echo $pid > /run/encode.pid
        '';
      };
    };
  };
}
