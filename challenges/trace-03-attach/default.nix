{
  title = "Find what a stuck process waits for";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [ strace ];
      systemd.services.worker = {
        wantedBy = [ "multi-user.target" ];
        after = [ "gym-setup.service" ];
        before = [ "getty.target" ];
        path = [ pkgs.coreutils ];
        script = "rm -f /run/gym.fifo; mkfifo /run/gym.fifo; exec cat /run/gym.fifo";
      };
    };
}
