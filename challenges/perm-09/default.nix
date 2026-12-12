{
  title = "Cut off a reader that is already in";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    users.users.alice.isNormalUser = true;
    systemd.services.watcher = {
      wantedBy = [ "multi-user.target" ];
      path = with pkgs; [ coreutils ];
      serviceConfig.User = "alice";
      # tail -f keeps the descriptor it opened while the file was still 644.
      script = "tail -f /srv/payroll.txt > /tmp/watcher.log";
    };
    systemd.services.payroll = {
      wantedBy = [ "multi-user.target" ];
      before = [ "watcher.service" ];
      serviceConfig.Type = "oneshot";
      script = "printf 'alice 4100\\nbob 4800\\n' > /srv/payroll.txt; chmod 644 /srv/payroll.txt";
    };
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" "watcher.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ coreutils ];
      serviceConfig.Type = "oneshot";
      script = ''
        sleep 2
        chmod 600 /srv/payroll.txt
        echo "carol 5400" >> /srv/payroll.txt
        mkdir -p /var/lib/gym
        sha256sum < /srv/payroll.txt > /var/lib/gym/payroll.sum
      '';
    };
  };
}
