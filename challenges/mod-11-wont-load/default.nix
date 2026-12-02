{
  title = "Find why a module won't load";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.site-config = {
      wantedBy = [ "multi-user.target" ];
      before = [ "getty.target" ];
      serviceConfig.Type = "oneshot";
      script = ''
        printf '# site defaults\nblacklist dummy\ninstall dummy /run/current-system/sw/bin/true\n' > /etc/modprobe.d/site.conf
      '';
    };
  };
}
