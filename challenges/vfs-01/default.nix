{
  title = "Catch a file that only exists briefly";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [ inotify-tools ];
      systemd.services.writer = {
        wantedBy = [ "multi-user.target" ];
        after = [ "gym-setup.service" ];
        before = [ "getty.target" ];
        path = [ pkgs.coreutils ];
        script = ''
          mkdir -p /srv/drop
          while :; do f=/srv/drop/batch-$((7000 + 731)).tmp; echo x > $f; sleep 0.2; rm $f; sleep 3; done
        '';
      };
    };
}
