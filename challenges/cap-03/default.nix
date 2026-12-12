{
  title = "Give a program a capability";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [ libcap ];
    systemd.services.gym-files = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      serviceConfig.Type = "oneshot";
      script = "cp ${pkgs.coreutils}/bin/true /root/server";
    };
  };
}
