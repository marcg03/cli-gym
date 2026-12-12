{
  title = "Run a command in a running OCI container";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  tools = p: [ p.crun p.jq ];
  machine = import ../../lib/rootfs.nix {
    path = "/srv/ct.tmp";
    extra = ''
      mkdir -p /srv/bundle && mv /srv/ct.tmp /srv/bundle/rootfs
      (cd /srv/bundle && crun spec && jq '.process.terminal = false | .process.args = [ "sleep", "1000" ] | .hostname = "gym-x4" | .root.readonly = true' config.json > c && mv c config.json)
    '';
    tools = p: [ p.crun p.jq ];
    config = { pkgs, ... }: {
      systemd.services.demo = {
        wantedBy = [ "multi-user.target" ];
        after = [ "gym-rootfs.service" ];
        serviceConfig = { Type = "oneshot"; RemainAfterExit = true; };
        script = "cd /srv/bundle && ${pkgs.crun}/bin/crun run -d demo";
      };
    };
  };
}
