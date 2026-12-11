{
  title = "Fix a program that is missing in a chroot";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  tools = p: [ p.glibc.bin ];
  machine = { pkgs, ... }: {
    systemd.services.gym-jail = {
      wantedBy = [ "multi-user.target" ];
      before = [ "getty.target" ];
      serviceConfig = { Type = "oneshot"; RemainAfterExit = true; };
      path = [ pkgs.coreutils ];
      script = ''
        mkdir -p /srv/jail/bin
        cp ${pkgs.hello}/bin/hello /srv/jail/bin/hello
        cp ${pkgs.hello}/bin/hello /srv/hello.orig
      '';
    };
  };
}
