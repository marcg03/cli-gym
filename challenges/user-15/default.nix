{
  title = "Give an account its missing home";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    environment.etc."skel/.bashrc" = { mode = "0644"; text = "alias ll='ls -l'\n"; };
    environment.etc."skel/.config/gym/settings" = { mode = "0644"; text = "theme = dark\n"; };
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ coreutils shadow ];
      serviceConfig.Type = "oneshot";
      script = ''
        useradd carol
      '';
    };
  };
}
