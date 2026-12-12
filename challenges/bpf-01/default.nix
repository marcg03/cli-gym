{
  title = "Catch who opens a file";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [ bpftrace ];
      systemd.services.poller = {
        wantedBy = [ "multi-user.target" ];
        after = [ "gym-setup.service" ];
        before = [ "getty.target" ];
        path = [ pkgs.coreutils ];
        script = ''
          mkdir -p /etc/gym; echo s3cret > /etc/gym/token
          while :; do read -r t < /etc/gym/token; sleep 2; done
        '';
      };
    };
}
